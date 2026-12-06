<?php

namespace App\Services;

use App\Models\ChatMessage;
use App\Models\CustomerOrder;
use App\Models\FileUpload;
use App\Models\OrderReturn;
use App\Models\User;
use App\Support\Fail;
use Illuminate\Support\Facades\DB;

/**
 * BPMN 5 — cabang Retur (barang SUDAH diterima).
 * Syarat otomatis: pesanan selesai & masih dalam masa retur (config miseku.return_days),
 * wajib bukti foto. Gagal syarat → tersimpan & ditolak otomatis.
 */
class ReturnService
{
    public function __construct(
        private RefundService $refunds,
        private NotificationService $notify,
    ) {}

    public function deadline(CustomerOrder $order): ?\Illuminate\Support\Carbon
    {
        return $order->completed_at?->copy()->addDays(config('miseku.return_days'));
    }

    public function eligibility(CustomerOrder $order): ?string
    {
        if ($order->order_status !== 'completed' || $order->order_type === 'ots_event') {
            return 'Retur hanya untuk pesanan yang sudah diterima.';
        }

        if (now()->gt($this->deadline($order))) {
            return 'Masa retur (' . config('miseku.return_days') . ' hari sejak diterima) sudah lewat.';
        }

        return null;
    }

    public function activeReturn(CustomerOrder $order): ?OrderReturn
    {
        return $order->returns()->whereIn('return_status', ['submitted', 'processing', 'approved', 'completed'])->latest('id')->first();
    }

    /** @param  array<int, string>  $photoUrls */
    public function request(CustomerOrder $order, User $buyer, string $reason, array $photoUrls): OrderReturn
    {
        Fail::unless($order->buyer_id === $buyer->id, 'Bukan pesananmu.');
        Fail::unless(count($photoUrls) > 0, 'Bukti foto wajib diunggah.');
        Fail::unless(! $this->activeReturn($order), 'Pesanan ini sudah pernah diajukan retur.');

        return DB::transaction(function () use ($order, $buyer, $reason, $photoUrls) {
            $problem = $this->eligibility($order);

            $return = OrderReturn::create([
                'customer_order_id' => $order->id,
                'buyer_id'          => $buyer->id,
                'reason'            => $reason,
                'photo_evidence'    => $photoUrls[0],
                'return_status'     => $problem ? 'rejected' : 'submitted',
            ]);

            foreach ($photoUrls as $i => $url) {
                FileUpload::create(['url' => $url, 'source_table' => 'order_return', 'source_id' => $return->id, 'uploaded_by' => $buyer->id, 'sort_order' => $i + 1]);
            }

            if ($problem) {
                $this->notify->send($buyer, 'order', 'Retur ditolak otomatis', "{$order->order_code}: {$problem}", $order);
            } else {
                $this->notify->send($order->artistProfile->user_id, 'order', 'Ada pengajuan retur', "Pembeli mengajukan retur {$order->order_code}: \"{$reason}\". Tinjau bukti foto di Studio → Pesanan.", $order);
            }

            return $return;
        });
    }

    /** Persetujuan mensyaratkan alamat retur; penolakan mensyaratkan alasan. */
    public function review(OrderReturn $return, User $artist, bool $approve, string $note, ?string $address = null, ?string $photo = null): void
    {
        DB::transaction(function () use ($return, $artist, $approve, $note, $address, $photo) {
            $return = OrderReturn::whereKey($return->id)->lockForUpdate()->with('order.artistProfile')->firstOrFail();
            $order = $return->order;
            Fail::unless($order->artistProfile->user_id === $artist->id, 'Bukan pesanan tokomu.');
            Fail::unless($return->return_status === 'submitted', 'Pengajuan retur ini sudah ditinjau.');
            Fail::unless($approve || mb_strlen(trim($note)) >= 3, 'Alasan penolakan wajib diisi.');
            Fail::unless(! $approve || mb_strlen(trim((string) $address)) >= 10, 'Alamat retur wajib diisi minimal 10 karakter.');
            $return->update(['return_status' => $approve ? 'processing' : 'rejected', 'return_address' => $approve ? trim($address) : null, 'artist_response' => trim($note) ?: null]);
            if ($photo) $this->addPhoto($return, $artist, $photo, 'return_artist_response');
            $this->chat($artist, $order, ($approve ? '[Retur disetujui] ' : '[Retur ditolak] ') . $note);
            $this->notify->send($order->buyer_id, 'order', $approve ? 'Retur disetujui' : 'Retur ditolak',
                $approve ? "Artis menyetujui retur {$order->order_code}. Lihat alamat tujuan, lalu isi kurir, resi, dan foto paket pada detail pesanan." : "Artis menolak retur {$order->order_code}: {$note}", $order);
        });
    }

    /** Untuk kasus retur lama yang sudah disetujui sebelum alamat dicatat. */
    public function updateAddress(OrderReturn $return, User $artist, string $address): void
    {
        DB::transaction(function () use ($return, $artist, $address) {
            $return = OrderReturn::whereKey($return->id)->lockForUpdate()->with('order.artistProfile')->firstOrFail();
            Fail::unless($return->order->artistProfile->user_id === $artist->id, 'Bukan pesanan tokomu.');
            Fail::unless($return->return_status === 'processing' && ! $return->return_sent_at, 'Alamat retur sudah tidak bisa diubah.');
            Fail::unless(mb_strlen(trim($address)) >= 10 && mb_strlen(trim($address)) <= 1000, 'Alamat retur wajib 10–1000 karakter.');
            $return->update(['return_address' => trim($address)]);
            $this->notify->send($return->buyer_id, 'order', 'Alamat retur tersedia', "Alamat pengiriman kembali untuk {$return->order->order_code} tersedia di detail pesanan.", $return->order);
        });
    }

    public function shipBack(OrderReturn $return, User $buyer, string $courier, string $tracking, string $photo): void
    {
        DB::transaction(function () use ($return, $buyer, $courier, $tracking, $photo) {
            $return = OrderReturn::whereKey($return->id)->lockForUpdate()->with('order.artistProfile')->firstOrFail();
            Fail::unless($return->buyer_id === $buyer->id && $return->order->buyer_id === $buyer->id, 'Bukan retur milikmu.');
            Fail::unless($return->return_status === 'processing' && ! $return->return_sent_at && filled($return->return_address), 'Retur belum dapat dikirim.');
            Fail::unless(mb_strlen(trim($courier)) >= 2 && mb_strlen(trim($courier)) <= 60 && mb_strlen(trim($tracking)) >= 4 && mb_strlen(trim($tracking)) <= 100, 'Kurir dan nomor resi wajib diisi.');
            Fail::unless(filled($photo), 'Foto paket retur wajib diisi.');
            $this->addPhoto($return, $buyer, $photo, 'return_delivery_proof');
            $return->update(['return_courier' => trim($courier), 'return_tracking' => trim($tracking), 'return_sent_at' => now()]);
            $this->notify->send($return->order->artistProfile->user_id, 'order', 'Barang retur dikirim', "Pembeli mengirim data kurir dan resi retur {$return->order->order_code}.", $return->order);
        });
    }

    public function inspect(OrderReturn $return, User $artist, bool $ok, string $note, ?string $photo = null): void
    {
        DB::transaction(function () use ($return, $artist, $ok, $note, $photo) {
            $return = OrderReturn::whereKey($return->id)->lockForUpdate()->with('order.artistProfile')->firstOrFail();
            $order = $return->order;
            Fail::unless($order->artistProfile->user_id === $artist->id, 'Bukan pesanan tokomu.');
            Fail::unless($return->return_status === 'processing' && $return->return_sent_at && filled($return->return_tracking), 'Pembeli belum mengisi pengiriman retur.');
            Fail::unless($ok || mb_strlen(trim($note)) >= 3, 'Alasan penolakan retur wajib diisi.');
            if ($photo) $this->addPhoto($return, $artist, $photo, 'return_artist_response');
            $return->update(['artist_response' => trim($note) ?: null]);
            $this->chat($artist, $order, ($ok ? '[Barang retur diterima & sesuai] ' : '[Barang retur tidak sesuai] ') . $note);
            if (! $ok) {
                $return->update(['return_status' => 'rejected']);
                $this->notify->send($order->buyer_id, 'order', 'Retur ditolak setelah pemeriksaan', "Barang retur {$order->order_code} tidak sesuai: {$note}", $order);
                return;
            }
            $return->update(['return_status' => 'approved']);
            $result = $this->refunds->refundOrder($order, 'Retur disetujui');
            if (! $result['manual']) $return->update(['return_status' => 'completed']);
            $this->notify->send($artist, 'order', 'Retur diterima', "Refund retur {$order->order_code} masuk proses admin.", $order);
        });
    }

    private function addPhoto(OrderReturn $return, User $user, string $path, string $type): void
    {
        Fail::unless(str_starts_with($path, 'order-proofs/') && \Illuminate\Support\Facades\Storage::disk('local')->exists($path), 'Bukti foto tidak valid.');
        FileUpload::create(['url' => $path, 'source_table' => $type, 'source_id' => $return->id, 'uploaded_by' => $user->id, 'sort_order' => 1]);
    }

    private function chat(User $artist, CustomerOrder $order, string $body): void
    {
        ChatMessage::create([
            'sender_id' => $artist->id, 'receiver_id' => $order->buyer_id, 'customer_order_id' => $order->id,
            'message_body' => $body, 'sent_at' => now(),
        ]);
    }
}
