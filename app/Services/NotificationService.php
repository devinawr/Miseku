<?php

namespace App\Services;

use App\Models\CustomerOrder;
use App\Models\FandomMember;
use App\Models\Product;
use App\Models\TrackTransaksi;
use App\Models\User;
use Illuminate\Support\Collection;

class NotificationService
{
    public function send(User|int $to, string $type, string $title, string $body, ?CustomerOrder $order = null): ?TrackTransaksi
    {
        $user = $to instanceof User ? $to : User::find($to);

        if (! $user || $user->email === config('miseku.ots_buyer_email')) {
            return null; // akun "Pembeli Umum (Event)" tidak menerima notifikasi
        }

        return TrackTransaksi::create([
            'user_id'           => $user->id,
            'customer_order_id' => $order?->id,
            'title'             => mb_substr($title, 0, 150),
            'body'              => $body,
            'notification_type' => $type,
            'is_read'           => false,
        ]);
    }

    /** Kirim ke semua admin aktif (mis. pengajuan penarikan dana). */
    public function toAdmins(string $type, string $title, string $body): void
    {
        User::where('role', 'admin')->where('is_active', true)->get()
            ->each(fn (User $admin) => $this->send($admin, $type, $title, $body));
    }

    /**
     * Fandom yang diminati user = fandom favorit + fandom yang diikuti di komunitas.
     *
     * @return Collection<int,int>
     */
    public function interestFandomIds(User $user): Collection
    {
        return $user->favoriteFandoms()->pluck('fandom.id')
            ->merge(FandomMember::where('user_id', $user->id)->pluck('fandom_id'))
            ->map(fn ($id) => (int) $id)->unique()->values();
    }

    /** Produk baru (14 hari terakhir) dari fandom yang diminati, dihitung saat dibaca. */
    public function newProductsFor(User $user, int $days = 14, int $limit = 12): Collection
    {
        $fandoms = $this->interestFandomIds($user);

        if ($fandoms->isEmpty()) {
            return collect();
        }

        return Product::visible()
            ->with(['primaryImage', 'openBatch', 'artistProfile', 'merchandiseType', 'character.fandom'])
            ->whereHas('character', fn ($q) => $q->whereIn('fandom_id', $fandoms))
            ->whereHas('artistProfile', fn ($q) => $q->where('user_id', '!=', $user->id))
            ->where('created_at', '>=', now()->subDays($days))
            ->latest('created_at')
            ->take($limit)
            ->get();
    }

    public function announceNewProduct(Product $product): int
    {
        return 0;
    }

    public function linkFor(TrackTransaksi $note, User $viewer): string
    {
        if ($note->customer_order_id && $note->order) {
            return $note->order->buyer_id === $viewer->id
                ? route('orders.show', $note->customer_order_id)
                : ($viewer->isAdmin() ? route('admin.transactions', ['q' => $note->order->order_code]) : route('studio.orders.show', $note->customer_order_id));
        }

        // Notifikasi PO untuk artis (ditutup / gagal target) tidak terikat satu pesanan -> menu Batch PO
        if ($note->notification_type === 'order' && $viewer->isArtist() && str_starts_with($note->title, 'PO ')) {
            return route('studio.batches');
        }

        return match ($note->notification_type) {
            'withdrawal'  => $viewer->isAdmin() ? route('admin.withdrawals') : route('studio.balance'),
            'attribute'   => $viewer->isAdmin() ? route('admin.approvals') : route('studio.dashboard'),
            'community'   => $viewer->isAdmin() ? route('admin.community') : route('community'),
            // Notifikasi untuk artis (permintaan baru, penawaranku ditolak / tidak dipilih) -> Studio; sisanya untuk pembeli.
            'custom'      => $viewer->isArtist() && in_array($note->title, ['Permintaan custom baru', 'Penawaran custom ditolak', 'Penawaran custom tidak dipilih'], true)
                ? route('studio.custom', str_contains($note->title, 'Permintaan') ? [] : ['tab' => 'penawaran'])
                : route('custom.index'),
            'design_poll' => $viewer->isArtist() && str_contains($note->title, 'Voting kamu') ? route('studio.polls') : route('polls.index'),
            default       => route('notifications'),
        };
    }
}