<?php

namespace App\Services;

use App\Models\CustomerOrder;
use App\Models\Payment;
use App\Support\Money;
use App\Support\Fail;
use Illuminate\Support\Facades\DB;

/** Refund baru dicatat pending untuk transfer manual oleh admin. */
class RefundService
{
    public function __construct(
        private BalanceService $balance,
        private MidtransGateway $midtrans,
        private NotificationService $notify,
    ) {}

    /** @return array{total: float, manual: bool} */
    public function refundOrder(CustomerOrder $order, string $reason): array
    {
        return DB::transaction(function () use ($order, $reason) {
            $order = CustomerOrder::whereKey($order->id)->lockForUpdate()->firstOrFail();
            $order->load('payments');
            $total = 0.0;
            $manual = false;

            // tagihan yang masih menunggu ditutup
            $order->payments()->where('payment_status', 'pending')->where('payment_type', '!=', 'refund')->update(['payment_status' => 'failed', 'updated_at' => now()]);

            $paidTotal = (float) $order->payments->where('payment_type', '!=', 'refund')->whereIn('payment_status', ['success', 'refunded'])->sum('amount');
            $alreadyRefunded = (float) $order->payments->where('payment_type', 'refund')->whereIn('payment_status', ['success', 'pending'])->sum('amount');
            $outstanding = max(0, $paidTotal - $alreadyRefunded);

            foreach ($order->payments->where('payment_type', '!=', 'refund')->where('payment_status', 'success') as $paid) {
                $amount = min((float) $paid->amount, $outstanding);
                $outstanding -= $amount;

                if ($amount <= 0) {
                    continue;
                }

                // Refund baru selalu menunggu transfer manual admin.
                [$method, $status] = ['manual_transfer', 'pending'];
                $manual = $manual || $method === 'manual_transfer';

                $refund = Payment::create([
                    'customer_order_id' => $order->id,
                    'payment_type'      => 'refund',
                    'amount'            => $amount,
                    'payment_method'    => $paid->payment_method,
                    'refund_method'     => $method,
                    'payment_status'    => $status,
                    'paid_at'           => $status === 'success' ? now() : null,
                ]);

                if ($status === 'success') {
                    $paid->update(['payment_status' => 'refunded']);
                }

                $this->balance->refund($order, $refund, $amount, "Refund {$order->order_code} — {$reason}");
                $total += $amount;
            }

            if ($total > 0) {
                $this->notify->send($order->buyer_id, 'payment', 'Refund menunggu admin', "Refund " . Money::rp($total) . " untuk {$order->order_code} ({$reason}). Isi rekening pada detail pesanan. Admin menargetkan proses dalam 3 hari kerja setelah data lengkap; waktu aktual dapat berbeda.", $order);
                $this->notify->toAdmins('payment', 'Refund menunggu transfer', "Ada refund {$order->order_code} sebesar " . Money::rp($total) . '. Periksa Admin → Transaksi & refund → Refund.');
            }

            return ['total' => $total, 'manual' => $manual];
        });
    }

    /** Admin menyelesaikan refund manual + unggah bukti transfer. */
    public function completeManual(Payment $refund, string $proofUrl): void
    {
        DB::transaction(function () use ($refund, $proofUrl) {
            $refund = Payment::whereKey($refund->id)->lockForUpdate()->firstOrFail();
            Fail::unless($refund->payment_type === 'refund' && $refund->payment_status === 'pending' && $refund->refund_method === 'manual_transfer', 'Refund manual sudah berubah atau tidak valid.');
            Fail::unless((bool) $refund->refundBankAccount, 'Rekening untuk refund ini belum diisi pembeli.');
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
