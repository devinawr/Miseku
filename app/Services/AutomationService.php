<?php

namespace App\Services;

use App\Models\Cancellation;
use App\Models\CustomerOrder;
use App\Models\DesignPoll;
use App\Models\EventPickup;
use App\Models\Payment;
use App\Models\PoBatch;
use App\Support\Money;
use Illuminate\Support\Facades\DB;

/**
 * Pekerjaan terjadwal (scheduler) — semua timer di BPMN:
 *  1. Tagihan kedaluwarsa (tidak dibayar dalam N jam)
 *  2. Timer tutup PO → cek minimum (BPMN 3)
 *  3. Voting berakhir → pemenang (BPMN 3)
 *  4. Pengingat pelunasan harian & tenggat 14 hari → gagal + DP hangus (BPMN 2)
 *  5. Pengingat kirim harian & tenggat 14 hari → batal otomatis + refund (BPMN 2)
 *  6. Event selesai → QR yang tidak diambil hangus (forfeited)
 * Idempoten: aman dijalankan berkali-kali (pakai kolom *_reminder_stage & status).
 */
class AutomationService
{
    public function __construct(
        private PaymentService $payments,
        private PoService $po,
        private PollService $polls,
        private OrderService $orders,
        private RefundService $refunds,
        private BalanceService $balance,
        private RatingService $ratings,
        private NotificationService $notify,
    ) {}

    public function run(): array
    {
        $log = ['expired' => 0, 'po_closed' => 0, 'polls' => 0, 'settle_remind' => 0, 'settle_fail' => 0, 'ship_remind' => 0, 'ship_cancel' => 0, 'pickup_forfeit' => 0, 'poll_opened' => 0, 'auto_completed' => 0];

        // 1) tagihan kedaluwarsa
        Payment::where('payment_status', 'pending')->where('payment_type', '!=', 'refund')
            ->where('created_at', '<=', now()->subHours(max(1, (int) (config('miseku.payment_expiry_hours') ?: 24))))
            ->get()->each(function (Payment $p) use (&$log) {
                if ($this->payments->expireIfDue($p)) $log['expired']++;
            });

        // 2) PO lewat tanggal tutup
        PoBatch::where('batch_status', 'open')->where('closes_at', '<', now())->get()->each(function (PoBatch $b) use (&$log) {
            $this->po->evaluate($b);
            $log['po_closed']++;
        });

        // Voting baru terbuka: hanya yang memilih fandom, dan satu kali.
        DesignPoll::where('poll_status', 'running')->whereNotNull('fandom_id')->whereNull('open_notified_at')
            ->where('start_date', '<=', now())->where('end_date', '>=', now())->get()->each(function (DesignPoll $poll) use (&$log) {
                if ($this->polls->announceOpening($poll)) $log['poll_opened']++;
            });

        // PO hasil voting yang sudah benar-benar terbuka, sekali per batch.
        PoBatch::where('batch_status', 'open')->whereNull('vote_po_announced_at')->where('opens_at', '<=', now())->where('closes_at', '>=', now())
            ->whereHas('product', fn ($q) => $q->visible()->whereNotNull('design_option_id'))
            ->chunkById(100, function ($batches) {
                foreach ($batches as $batch) $this->polls->announceOpenPo($batch);
            });

        // Pengingat sekali per estimasi, ketika bulan estimasi tiba.
        PoBatch::whereIn('batch_status', ['open', 'closed', 'in_production'])
            ->whereNotNull('estimated_month')->whereDate('estimated_month', '<=', today('Asia/Jakarta')->toDateString())
            ->where(function ($q) { $q->whereNull('estimate_reminded_for')->orWhereColumn('estimate_reminded_for', '!=', 'estimated_month'); })
            ->chunkById(100, function ($batches) {
                foreach ($batches as $batch) $this->po->remindEstimate($batch);
            });

        // 3) voting berakhir
        DesignPoll::where('poll_status', 'running')->where('end_date', '<=', now())->get()->each(function (DesignPoll $poll) use (&$log) {
            $this->polls->finish($poll, onlyIfDue: true);
            $log['polls']++;
        });

        // Custom yang melewati estimasi: penanda dan notifikasi sekali per kejadian.
        CustomerOrder::where('order_type', 'custom')->whereIn('order_status', ['paid', 'awaiting_production', 'in_production'])
            ->whereNotNull('custom_estimate_at')->where('custom_estimate_at', '<=', now())->whereNull('custom_late_at')
            ->chunkById(100, fn ($orders) => $orders->each(fn ($o) => app(CustomDelayService::class)->markLate($o)));

        // 4) pelunasan
        CustomerOrder::where('order_status', 'awaiting_settlement')->whereNotNull('settlement_deadline')->get()->each(function (CustomerOrder $o) use (&$log) {
            if (now()->gte($o->settlement_deadline)) {
                $this->settlementTimeout($o);
                $log['settle_fail']++;
            } elseif ($this->remind($o, 'settlement')) {
                $log['settle_remind']++;
            }
        });

        // 5) tenggat kirim (kurir saja; pick-up mengikuti tanggal event)
        CustomerOrder::whereIn('order_status', ['paid', 'production_completed'])->whereNotNull('shipping_deadline')
            ->where('shipping_method', 'courier')->get()->each(function (CustomerOrder $o) use (&$log) {
                if (! $this->orders->isReadyToShip($o)) {
                    return;
                }
                if (now()->gte($o->shipping_deadline)) {
                    $this->shippingTimeout($o, 'Artis tidak mengirim pesanan sampai tenggat ' . config('miseku.shipping_days') . ' hari.');
                    $log['ship_cancel']++;
                } elseif ($this->remind($o, 'shipping')) {
                    $log['ship_remind']++;
                }
            });

        // 6) event pick-up berakhir
        CustomerOrder::where('shipping_method', 'event_pickup')->whereIn('order_status', ['paid', 'awaiting_production', 'in_production', 'production_completed', 'ready_for_pickup'])
            ->whereHas('booth.event', fn ($q) => $q->whereDate('end_date', '<', today('Asia/Jakarta')->toDateString()))
            ->get()->each(function (CustomerOrder $o) use (&$log) {
                $this->eventEnded($o);
                $log['pickup_forfeit']++;
            });

        // Hanya setelah kedatangan terverifikasi, tidak berdasarkan tanggal kirim.
        CustomerOrder::where('order_status', 'shipped')->whereNotNull('delivered_at')->where('auto_complete_hold', false)
            ->where('delivered_at', '<=', now()->subDays((int) config('miseku.auto_complete_days')))
            ->chunkById(100, function ($orders) use (&$log) {
                foreach ($orders as $order) if ($this->orders->autoCompleteDelivered($order)) $log['auto_completed']++;
            });

        return $log;
    }

    /** Satu pengingat per jendela 24 jam hingga batas waktu; nilai 50+ membedakan skema lama. */
    private function remind(CustomerOrder $order, string $kind): bool
    {
        return DB::transaction(function () use ($order, $kind) {
            $o = CustomerOrder::whereKey($order->id)->lockForUpdate()->first();
            if (! $o) return false;
            if ($kind === 'settlement' && $o->order_status !== 'awaiting_settlement') return false;
            if ($kind === 'shipping' && (! in_array($o->order_status, ['paid', 'production_completed'], true)
                || $o->shipping_method !== 'courier' || ! $this->orders->isReadyToShip($o))) return false;

            $deadline = $kind === 'settlement' ? $o->settlement_deadline : $o->shipping_deadline;
            if (! $deadline || now()->gte($deadline)) return false;
            $windowDays = max(1, min(200, (int) config($kind === 'settlement' ? 'miseku.settlement_days' : 'miseku.shipping_days', 14)));
            $daysLeft = max(1, (int) ceil(now()->diffInSeconds($deadline, false) / 86400));
            if ($daysLeft > $windowDays) return false;
            $stageCol = $kind === 'settlement' ? 'settlement_reminder_stage' : 'shipping_reminder_stage';
            $target = 50 + $windowDays - $daysLeft + 1;
            $previous = (int) $o->{$stageCol};
            if ($previous >= 50 && $previous >= $target) return false;

            if ($kind === 'settlement') {
                $rest = max(0, (float) $o->total_amount - $o->load('payments')->paidAmount());
                $this->notify->send($o->buyer_id, 'po_settlement', "Pengingat pelunasan (H-{$daysLeft})",
                    "Sisa pembayaran {$o->order_code} " . Money::rp($rest) . ' jatuh tempo ' . $deadline->copy()->timezone('Asia/Jakarta')->translatedFormat('d M Y H:i') . ' WIB. Lewat tenggat, pesanan gagal dan DP hangus.', $o);
            } else {
                $this->notify->send($o->artistProfile->user_id, 'order', "Pengingat kirim pesanan (H-{$daysLeft})",
                    "{$o->order_code} wajib dikirim paling lambat " . $deadline->copy()->timezone('Asia/Jakarta')->translatedFormat('d M Y H:i') . ' WIB. Lewat tenggat, pesanan batal otomatis dan refund pembeli diproses.', $o);
            }
            $o->update([$stageCol => $target]);
            return true;
        });
    }

    /** Pelunasan lewat tenggat → gagal, DP hangus jadi milik artis, penalti pembeli. */
    public function settlementTimeout(CustomerOrder $o): void
    {
        DB::transaction(function () use ($o) {
            $o = CustomerOrder::whereKey($o->id)->lockForUpdate()->firstOrFail();
            if ($o->order_status !== 'awaiting_settlement') {
                return;
            }

            $o->update(['order_status' => 'failed']);
            $o->payments()->where('payment_type', 'settlement')->where('payment_status', 'pending')->update(['payment_status' => 'expired', 'updated_at' => now()]);

            Cancellation::create([
                'customer_order_id' => $o->id, 'requester_id' => null, 'cancellation_type' => 'settlement_timeout',
                'reason' => 'Pelunasan tidak dibayar sampai tenggat ' . config('miseku.settlement_days') . ' hari.',
                'cancellation_status' => 'approved', 'resolved_at' => now(),
            ]);

            $tx = $this->balance->forfeit($o, "DP {$o->order_code} hangus (lewat tenggat pelunasan)");
            $this->ratings->recalcBuyer($o->buyer_id);

            $this->notify->send($o->buyer_id, 'po_settlement', 'Pesanan gagal — DP hangus', "Pelunasan {$o->order_code} tidak dibayar sampai tenggat. Pesanan gagal dan DP menjadi milik artis.", $o);
            $this->notify->send($o->artistProfile->user_id, 'po_settlement', 'Pembeli tidak melunasi — DP jadi milikmu',
                "{$o->order_code} gagal karena lewat tenggat pelunasan. DP " . Money::rp($tx?->amount ?? 0) . ' masuk ke saldo tersedia.', $o);
        });
    }

    /** Artis lewat tenggat kirim → batal otomatis, refund penuh, penalti artis. */
    public function shippingTimeout(CustomerOrder $o, string $reason): void
    {
        DB::transaction(function () use ($o, $reason) {
            $o = CustomerOrder::whereKey($o->id)->lockForUpdate()->firstOrFail();
            if (! in_array($o->order_status, CustomerOrder::ACTIVE, true) || $o->order_status === 'shipped') {
                return;
            }
            // Tenggat kurir wajib diperiksa ulang setelah lock (hindari race dengan pengiriman).
            if ($o->isCourier() && (! $o->shipping_deadline || now()->lt($o->shipping_deadline) || ! $this->orders->isReadyToShip($o))) return;

            $o->update(['order_status' => 'cancelled']);
            // pengajuan pembatalan pembeli yang masih terbuka ikut ditutup
            $o->cancellations()->whereIn('cancellation_status', ['submitted', 'in_discussion'])->update([
                'cancellation_status' => 'rejected', 'artist_response' => 'Ditutup otomatis — pesanan sudah dibatalkan sistem karena lewat tenggat.',
                'resolved_at' => now(), 'updated_at' => now(),
            ]);
            Cancellation::create([
                'customer_order_id' => $o->id, 'requester_id' => null, 'cancellation_type' => 'shipping_timeout',
                'reason' => $reason, 'cancellation_status' => 'approved', 'resolved_at' => now(),
            ]);

            $this->orders->restoreStock($o);
            $this->refunds->refundOrder($o, 'Batal otomatis — lewat tenggat kirim');
            $o->customRequest?->update(['request_status' => 'cancelled']);
            $this->ratings->recalcArtist($o->artist_profile_id);

            $this->notify->send($o->artistProfile->user_id, 'cancellation', 'Pesanan batal otomatis', "{$o->order_code} dibatalkan sistem: {$reason} Refund pembeli diproses dan rating tokomu terkena penalti.", $o);
            $this->notify->send($o->buyer_id, 'cancellation', 'Pesanan dibatalkan otomatis', "{$o->order_code} dibatalkan karena artis tidak menyerahkan barang tepat waktu. Refund penuh diproses.", $o);
        });
    }

    /** Event berakhir: QR tidak diambil → hangus; pesanan yang belum siap → kesalahan artis (refund). */
    private function eventEnded(CustomerOrder $o): void
    {
        if ($o->order_status === 'ready_for_pickup') {
            DB::transaction(function () use ($o) {
                EventPickup::where('customer_order_id', $o->id)->where('pickup_status', 'not_picked_up')->update(['pickup_status' => 'forfeited', 'updated_at' => now()]);
                $o->update(['order_status' => 'failed']);
                $this->balance->forfeit($o, "Pesanan {$o->order_code} tidak diambil sampai event berakhir");

                $this->notify->send($o->buyer_id, 'event_pickup', 'Pengambilan hangus', "{$o->order_code} tidak diambil sampai event berakhir. Sesuai ketentuan, pesanan hangus.", $o);
                $this->notify->send($o->artistProfile->user_id, 'event_pickup', 'Pesanan tidak diambil', "{$o->order_code} tidak diambil sampai event berakhir. Dana pesanan masuk ke saldo tersedia.", $o);
            });

            return;
        }

        $this->shippingTimeout($o, 'Pesanan belum disiapkan artis sampai event pengambilan berakhir.');
    }
}