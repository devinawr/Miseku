<?php

namespace App\Services;

use App\Models\CustomerOrder;
use App\Models\Payment;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;

/**
 * Tagihan & pencatatan pembayaran (BPMN 1 & 2).
 * midtrans_order_id unik per tagihan: ORD-xxx-DP / ORD-xxx-LUNAS / ORD-xxx-FULL
 * (tagihan ulang setelah kedaluwarsa diberi akhiran -2, -3, ...).
 */
class PaymentService
{
    public function __construct(
        private BalanceService $balance,
        private MidtransGateway $midtrans,
    ) {}

    public function createInvoice(CustomerOrder $order, string $type, float $amount): Payment
    {
        $suffix = ['dp' => 'DP', 'settlement' => 'LUNAS', 'full' => 'FULL'][$type];
        $base = $order->order_code . '-' . $suffix;
        $tries = Payment::where('customer_order_id', $order->id)->where('payment_type', $type)->count();
        $midtransId = $tries === 0 ? $base : $base . '-' . ($tries + 1);

        return Payment::create([
            'customer_order_id' => $order->id,
            'payment_type'      => $type,
            'amount'            => round($amount, 2),
            'midtrans_order_id' => $midtransId,
            'payment_status'    => 'pending',
        ]);
    }

    /** Terbitkan ulang tagihan yang kedaluwarsa (mis. pelunasan yang belum lewat tenggat). */
    public function reissue(Payment $old): Payment
    {
        return $this->createInvoice($old->order, $old->payment_type, (float) $old->amount);
    }

    /** Webhook / simulasi → pembayaran berhasil. Idempoten. */
    public function markSuccess(Payment $payment, ?string $method, ?string $transactionId = null, ?Carbon $paidAt = null, ?Carbon $settledAt = null): Payment
    {
        return DB::transaction(function () use ($payment, $method, $transactionId, $paidAt, $settledAt) {
            $payment = Payment::whereKey($payment->id)->lockForUpdate()->firstOrFail();

            if ($payment->payment_type === 'refund') return $payment;
            // Transaksi simulasi bukan settlement Midtrans dan tidak boleh disimpan sebagai bukti provider.
            if (in_array($payment->payment_status, ['success', 'refunded'], true)) {
                if ($settledAt && ! $payment->midtrans_settled_at) $payment->update(['midtrans_settled_at' => $settledAt]);
                return $payment;
            }

            $order = CustomerOrder::whereKey($payment->customer_order_id)->lockForUpdate()->firstOrFail();

            // Pesanan sudah dibatalkan/gagal (mis. kedaluwarsa duluan) → uang dicatat lalu langsung direfund.
            $payment->update([
                'payment_status'          => 'success',
                'payment_method'          => $method,
                'midtrans_transaction_id' => $transactionId,
                'paid_at'                 => $paidAt ?? now(),
                'midtrans_settled_at'     => $settledAt,
            ]);

            $this->balance->hold($order, $payment, (float) $payment->amount);

            if (in_array($order->order_status, ['cancelled', 'failed'], true)) {
                app(RefundService::class)->refundOrder($order->fresh('payments'), 'Pembayaran masuk setelah pesanan dibatalkan');

                return $payment;
            }

            app(OrderService::class)->afterPayment($order, $payment);

            return $payment->fresh();
        });
    }

    /** Tagihan awal langsung dibatalkan saat kedaluwarsa; pelunasan tetap diverifikasi seperti sebelumnya. */
    public function expireIfDue(Payment $payment): bool
    {
        $payment->refresh();
        if ($payment->payment_type === 'refund' || $payment->payment_status !== 'pending' || now()->lt($payment->created_at->copy()->addHours(max(1, (int) (config('miseku.payment_expiry_hours') ?: 24))))) return false;

        if (in_array($payment->payment_type, ['full', 'dp'], true) && $payment->order->order_status === 'awaiting_payment') {
            // Putuskan di database tanpa menunggu koneksi Midtrans. markFailed melakukan lock dan idempoten.
            $this->markFailed($payment, 'expired');
            $payment->refresh();
            if ($payment->payment_status !== 'expired') return false;
            if ($this->midtrans->isLive() && $payment->snap_token) {
                try {
                    // Upaya menutup transaksi di provider. Pembayaran terlambat yang masuk melalui
                    // webhook tetap dicatat dan masuk proses refund oleh markSuccess().
                    $status = $this->midtrans->expireTransaction($payment->midtrans_order_id);
                    if (! $status) \Illuminate\Support\Facades\Log::warning('Transaksi kedaluwarsa perlu rekonsiliasi Midtrans', ['payment_id' => $payment->id]);
                    elseif (in_array($status['transaction_status'] ?? '', ['settlement', 'capture'], true)) $this->handleMidtrans($status);
                } catch (\Throwable $e) {
                    \Illuminate\Support\Facades\Log::warning('Transaksi kedaluwarsa perlu rekonsiliasi Midtrans', ['payment_id' => $payment->id]);
                }
            }
            return true;
        }

        if ($this->midtrans->isLive() && $payment->snap_token) {
            try {
                $status = $this->midtrans->statusForExpiry($payment->midtrans_order_id);
                if (! $status) return false; // Tidak yakin uang belum masuk: coba lagi nanti.
                $transactionStatus = $status['transaction_status'] ?? '';
                if ($transactionStatus === 'pending') {
                    $status = $this->midtrans->expireTransaction($payment->midtrans_order_id);
                    if (! $status) return false;
                    $transactionStatus = $status['transaction_status'] ?? '';
                }
                if (in_array($transactionStatus, ['settlement', 'capture'], true)) {
                    $this->handleMidtrans($status);
                    return false;
                }
                if (! in_array($transactionStatus, ['not_found', 'expire', 'deny', 'cancel', 'failure'], true)) return false;
            } catch (\Throwable $e) {
                \Illuminate\Support\Facades\Log::warning('Status pembayaran kedaluwarsa belum dapat diperiksa', ['payment_id' => $payment->id]);
                return false;
            }
        }
        $this->markFailed($payment, 'expired');
        return $payment->fresh()->payment_status === 'expired';
    }

    /** Pembayaran gagal / kedaluwarsa. Tagihan pertama yang gagal → pesanan dibatalkan & stok kembali. */
    public function markFailed(Payment $payment, string $status = 'expired'): void
    {
        DB::transaction(function () use ($payment, $status) {
            $payment = Payment::whereKey($payment->id)->lockForUpdate()->firstOrFail();

            if ($payment->payment_status !== 'pending') {
                return;
            }

            $payment->update(['payment_status' => $status]);
            $order = $payment->order;

            if (in_array($payment->payment_type, ['dp', 'full'], true) && $order->order_status === 'awaiting_payment') {
                $hours = max(1, (int) (config('miseku.payment_expiry_hours') ?: 24));
                $timedOut = $status === 'expired' && now()->gte($payment->created_at->copy()->addHours($hours));
                app(OrderService::class)->cancelUnpaid($order, $timedOut
                    ? "Pesanan hangus karena tidak dibayar dalam {$hours} jam."
                    : ($status === 'expired' ? 'Tagihan kedaluwarsa.' : 'Pembayaran gagal/dibatalkan.'), true, $timedOut);
            }
        });
    }

    /** Proses notifikasi Midtrans (webhook atau hasil cek status). */
    public function handleMidtrans(array $payload): ?Payment
    {
        $payment = Payment::where('midtrans_order_id', $payload['order_id'] ?? '')->first();

        if (! $payment) {
            return null;
        }

        [$status, $method] = $this->midtrans->interpret($payload);

        if ($status === 'success') {
            // Jangan memproses pembayaran bila verifikasi API gagal atau data berbeda.
            try {
                if (! $this->midtrans->isLive()) return $payment->fresh();
                $verified = $this->midtrans->status($payment->midtrans_order_id);
                if (! is_array($verified) || ($verified['order_id'] ?? '') !== $payment->midtrans_order_id
                    || ! isset($verified['gross_amount']) || ! is_numeric($verified['gross_amount'])
                    || abs((float) $verified['gross_amount'] - (float) $payment->amount) >= 0.005) return $payment->fresh();
                [$verifiedStatus, $verifiedMethod] = $this->midtrans->interpret($verified);
                if ($verifiedStatus !== 'success') return $payment->fresh();
                $settledAt = ($verified['transaction_status'] ?? '') === 'settlement'
                    ? (! empty($verified['settlement_time']) ? Carbon::parse($verified['settlement_time'], 'Asia/Jakarta')->utc() : now()) : null;
                return $this->markSuccess($payment, $verifiedMethod, $verified['transaction_id'] ?? null, $settledAt, $settledAt);
            } catch (\Throwable $e) {
                \Illuminate\Support\Facades\Log::warning('Verifikasi status Midtrans gagal', ['payment_id' => $payment->id]);
                return $payment->fresh();
            }
        }

        if (in_array($status, ['failed', 'expired'], true)) {
            $this->markFailed($payment, $status);
        }

        return $payment->fresh();
    }
}
