<?php

namespace App\Services;

use App\Models\CustomerOrder;
use App\Models\Payment;
use App\Support\Money;
use App\Support\Fail;
use Illuminate\Support\Facades\DB;

/** Refund manual per pembayaran, menunggu tiga hari kerja dan verifikasi admin. */
class RefundService
{
    public function __construct(
        private BalanceService $balance,
        private MidtransGateway $midtrans,
        private NotificationService $notify,
    ) {}

    /** Refund baru selalu masuk antrean manual, satu baris untuk setiap pembayaran sumber. */
    public function refundOrder(CustomerOrder $order, string $reason): array
    {
        return DB::transaction(function () use ($order, $reason) {
            $order = CustomerOrder::whereKey($order->id)->lockForUpdate()->firstOrFail();
            $payments = $order->payments()->lockForUpdate()->orderBy('id')->get();
            // Tidak menebak hubungan refund lama: risiko refund ganda.
            Fail::unless(! $payments->where('payment_type', 'refund')->whereIn('payment_status', ['success', 'pending'])->contains(fn ($p) => ! $p->source_payment_id),
                'Refund lama belum memiliki pembayaran sumber. Minta admin memeriksa dan merekonsiliasi terlebih dahulu.');
            $order->payments()->where('payment_status', 'pending')->where('payment_type', '!=', 'refund')->update(['payment_status' => 'failed', 'updated_at' => now()]);
            $total = 0.0;
            $manual = $payments->where('payment_type', 'refund')->where('payment_status', 'pending')->isNotEmpty();
            foreach ($payments->where('payment_type', '!=', 'refund')->where('payment_status', 'success') as $paid) {
                if ($payments->where('payment_type', 'refund')->where('source_payment_id', $paid->id)->whereIn('payment_status', ['pending', 'success'])->isNotEmpty()) continue;
                $amount = (float) $paid->amount;
                if ($amount <= 0) continue;
                $refund = Payment::create([
                    'customer_order_id' => $order->id, 'source_payment_id' => $paid->id,
                    'payment_type' => 'refund', 'amount' => $amount, 'payment_method' => $paid->payment_method,
                    'refund_method' => 'manual_transfer', 'payment_status' => 'pending',
                ]);
                $this->balance->refund($order, $refund, $amount, "Refund {$order->order_code} — {$reason}");
                $total += $amount;
                $manual = true;
            }
            if ($total > 0) {
                $this->notify->send($order->buyer_id, 'payment', 'Refund menunggu proses admin',
                    'Refund ' . Money::rp($total) . " untuk {$order->order_code} menunggu rekening dan batas 3 hari kerja sejak tiap pembayaran berhasil.", $order);
            }
            return ['total' => $total, 'manual' => $manual];
        });
    }

    /** Penghitungan internal; bukan bukti dana sudah cair di bank/Midtrans. */
    public function readyAt(Payment $refund): ?\Carbon\CarbonImmutable
    {
        if ($refund->payment_type !== 'refund' || ! $refund->source_payment_id) return null;
        $paid = $refund->sourcePayment;
        if (! $paid || (int) $paid->customer_order_id !== (int) $refund->customer_order_id || ! $paid->paid_at
            || ! in_array($paid->payment_status, ['success', 'refunded'], true) || $paid->payment_type === 'refund') return null;
        return app(WithdrawalEligibilityService::class)->paymentReadyAt($paid);
    }

    /** Admin menyelesaikan refund manual + unggah bukti transfer. */
    public function completeManual(Payment $refund, string $proofUrl): void
    {
        DB::transaction(function () use ($refund, $proofUrl) {
            $refund = Payment::whereKey($refund->id)->lockForUpdate()->firstOrFail();
            Fail::unless($refund->payment_type === 'refund' && $refund->payment_status === 'pending' && $refund->refund_method === 'manual_transfer', 'Refund manual sudah berubah atau tidak valid.');
            $source = $refund->source_payment_id ? Payment::whereKey($refund->source_payment_id)->lockForUpdate()->first() : null;
            $refund->setRelation('sourcePayment', $source);
            $readyAt = $this->readyAt($refund);
            Fail::unless((bool) $readyAt, 'Waktu pembayaran sumber atau kalender kerja tidak tersedia; refund harus diperiksa admin.');
            Fail::unless(now()->gte($readyAt), 'Refund belum dapat ditransfer; tunggu hingga ' . $readyAt->translatedFormat('d M Y H:i') . ' WIB.');
            Fail::unless((bool) $refund->refundBankAccount, 'Rekening untuk refund ini belum tersedia.');
            $refund->update(['payment_status' => 'success', 'refund_proof' => $proofUrl, 'paid_at' => now()]);
            $order = $refund->order()->with('payments')->first();

            // tandai pembayaran asal sebagai refunded bila seluruh dana sudah kembali
            if ($order->payments->where('payment_type', 'refund')->where('payment_status', 'pending')->isEmpty()) {
                $order->payments()->where('payment_type', '!=', 'refund')->where('payment_status', 'success')->update(['payment_status' => 'refunded', 'updated_at' => now()]);
                $order->returns()->where('return_status', 'approved')->update(['return_status' => 'completed', 'updated_at' => now()]);
            }

            $this->notify->send($order->buyer_id, 'payment', 'Refund manual sudah ditransfer', 'Admin sudah mentransfer refund ' . Money::rp($refund->amount) . " untuk {$order->order_code}. Bukti transfer bisa dilihat di detail pesanan.", $order);
        });
    }
}
