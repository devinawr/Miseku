<div class="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
    <x-admin-nav />
    <x-page-title title="Pengguna">
        <select wire:model.live="role" class="ms-select w-40"><option value="">Semua peran</option><option value="buyer">Pembeli</option><option value="artist">Artis</option><option value="admin">Admin</option></select>
        <input type="search" wire:model.live.debounce.300ms="q" class="ms-input w-64" placeholder="Cari nama / email…">
    </x-page-title>
    @if ($applications->isNotEmpty())
        <h2 class="ms-section-title mb-3">Pengajuan toko menunggu pemeriksaan</h2>
        <div class="mb-6 space-y-3">
            @foreach ($applications as $a)
                <div class="ms-card space-y-2 p-5" wire:key="application-{{ $a->id }}">
                    <p class="font-bold">{{ $a->shop_name }} · {{ $a->user->name }} ({{ $a->user->email }})</p>
                    <p class="text-sm">{{ $a->shop_description }} · {{ $a->shop_address }}</p>
                    <p class="text-sm">Akun sosial: <a href="{{ $a->social_url }}" target="_blank" rel="noopener noreferrer" class="ms-link">{{ $a->social_url }}</a></p>
                    <label class="ms-label" for="application-note-{{ $a->id }}">Alasan penolakan <span class="text-red-600" aria-label="wajib jika menolak">*</span> <span class="font-normal text-ink-500">jika menolak</span></label>
                    <input id="application-note-{{ $a->id }}" wire:model="applicationNotes.{{ $a->id }}" class="ms-input" placeholder="Alasan penolakan">
                    @error('applicationNotes.' . $a->id)<p class="ms-error">{{ $message }}</p>@enderror
                    <button type="button" wire:click="decideApplication({{ $a->id }}, true)" wire:confirm="Identitas artis sudah diperiksa?" class="ms-btn-primary">Setujui toko</button>
                    <button type="button" wire:click="decideApplication({{ $a->id }}, false)" class="ms-btn-ghost">Tolak</button>
                </div>
            @endforeach
        </div>
    @endif
    @if ($ratingDetails)
        @php $detail = $ratingDetails; $uDetail = $detail['user']; $pen = $detail['penalty']; @endphp
        <section class="ms-card mb-5 space-y-3 p-5" aria-label="Rincian rating">
            <div class="flex justify-between gap-4"><h2 class="font-extrabold">Rincian rating {{ $detail['isArtist'] ? 'toko' : 'pembeli' }}: {{ $uDetail->name }}</h2><button type="button" wire:click="closeRating" class="ms-link">Tutup</button></div>
            <p class="text-sm">Rata-rata ulasan: <b>{{ number_format($detail['average'], 2) }}</b> dari {{ $detail['count'] }} ulasan.
                Total penalti saat ini: <b>{{ number_format($pen['total'], 2) }}</b>.
                Rating tercatat: <b>{{ number_format((float) ($detail['isArtist'] ? $uDetail->artistProfile->rating : $uDetail->rating_as_buyer), 2) }}</b>.</p>
            <p class="text-sm text-ink-600">Batal sukarela: {{ $pen['voluntary'] }} × {{ $detail['settings']->penalty_voluntary }};
                {{ $detail['isArtist'] ? 'terlambat kirim' : 'terlambat pelunasan' }}: {{ $pen['timeout'] }} × {{ $detail['isArtist'] ? $detail['settings']->penalty_shipping_timeout : $detail['settings']->penalty_settlement_timeout }}.
                Tanpa ulasan, rating ditampilkan 0. Penalti dihitung memakai pengaturan yang berlaku saat ini.</p>
            <p class="text-sm font-bold">Kejadian penalti terbaru (maksimal 50)</p>
            <div class="divide-y divide-ink-100">
                @forelse ($detail['events'] as $event)
                    <div class="py-2 text-sm">{{ $event->order?->order_code ?? '-' }} · {{ match ($event->cancellation_type) { 'voluntary' => 'Batal sukarela', 'shipping_timeout' => 'Terlambat kirim', 'settlement_timeout' => 'Tidak melunasi', default => $event->cancellation_type } }}
                        @if ($event->reason)<p class="text-ink-500">{{ $event->reason }}</p>@endif</div>
                @empty <p class="text-sm text-ink-500">Tidak ada kejadian penalti.</p> @endforelse
            </div>
            <p class="text-sm font-bold">Ulasan terbaru (maksimal 50)</p>
            <div class="divide-y divide-ink-100">
                @forelse ($detail['reviews'] as $review)
                    <div class="py-2 text-sm"><b>★ {{ $review->rating }}</b> · {{ $review->reviewer?->name ?? 'Pengguna' }} · {{ $review->order?->order_code ?? '-' }}
                        @if ($review->comment)<p>{{ $review->comment }}</p>@endif</div>
                @empty <p class="text-sm text-ink-500">Belum ada ulasan.</p> @endforelse
            </div>
        </section>
    @endif
    <p class="mb-3 text-xs text-ink-500">Saldo dihitung dari catatan Miseku, bukan saldo Midtrans. Pengajuan diproses sudah dikurangi dari saldo bisa diajukan. Admin tetap wajib mengecek saldo Midtrans sebelum transfer.</p>
    @if ($moderationTargetId)
        <form wire:submit="deactivate" class="ms-card mb-5 space-y-3 p-5">
            <h2 class="font-extrabold">Nonaktifkan akun: {{ $users->firstWhere('id', $moderationTargetId)?->name ?? 'pengguna' }}</h2>
            <label class="block"><span class="ms-label">Alasan <span class="text-red-600">*</span></span><textarea wire:model="moderationReason" class="ms-input" maxlength="1000" required></textarea></label>
            @error('moderationReason')<p class="ms-error">{{ $message }}</p>@enderror
            <label class="block"><span class="ms-label">Foto bukti (opsional, maks. 4 MB)</span><input type="file" wire:model="moderationPhoto" accept="image/*" class="block text-sm"></label>
            @error('moderationPhoto')<p class="ms-error">{{ $message }}</p>@enderror
            <button type="submit" class="ms-btn-danger" wire:loading.attr="disabled">Nonaktifkan akun</button>
            <button type="button" wire:click="$set('moderationTargetId', null)" class="ms-btn-ghost">Batal</button>
        </form>
    @endif
    <div class="ms-card overflow-x-auto">
        <table class="w-full min-w-[1100px] text-sm">
            <thead class="bg-ink-50 text-left text-xs font-bold text-ink-500 uppercase"><tr><th class="px-4 py-3">Nama</th><th class="px-4 py-3">Peran</th><th class="px-4 py-3">Rating</th><th class="px-4 py-3">Saldo artis</th><th class="px-4 py-3">Pesanan</th><th class="px-4 py-3">Status</th><th></th></tr></thead>
            <tbody class="divide-y divide-ink-100">
                @foreach ($users as $u)
                    <tr wire:key="u-{{ $u->id }}">
                        <td class="px-4 py-3"><b>{{ $u->name }}</b><br><span class="text-xs text-ink-500">{{ $u->email }}</span></td>
                        <td class="px-4 py-3">{{ ['admin' => 'Admin', 'artist' => 'Artis', 'buyer' => 'Pembeli'][$u->role] }}@if ($u->artistProfile)<br><a href="{{ route('artist.shop', $u->artistProfile) }}" wire:navigate class="ms-link text-xs">{{ $u->artistProfile->shop_name }}</a>@endif</td>
                        <td class="px-4 py-3 text-xs">
                            <button type="button" wire:click="showRating({{ $u->id }}, 'buyer')" class="ms-link text-left">Pembeli ★ {{ number_format((float) $u->rating_as_buyer, 2) }} ({{ $u->rating_count_as_buyer }})</button>
                            @if ($u->artistProfile)<br><button type="button" wire:click="showRating({{ $u->id }}, 'artist')" class="ms-link text-left">Toko ★ {{ number_format((float) $u->artistProfile->rating, 2) }} ({{ $u->artistProfile->rating_count }})</button>@endif
                        </td>
                        <td class="px-4 py-3 text-xs">
                            @if ($u->artistProfile)
                                @php $saldo = $eligibility[$u->artistProfile->id]; @endphp
                                <p>Bisa diajukan: <b><x-rupiah :value="$saldo['eligible']" /></b></p>
                                <p>Tertahan pesanan: <x-rupiah :value="$u->artistProfile->held_balance" /></p>
                                <p>Menunggu 3 hari kerja: <x-rupiah :value="$saldo['waiting_settlement']" /></p>
                                <p>Saldo tersedia: <x-rupiah :value="$u->artistProfile->available_balance" /></p>
                                <p>Pengajuan diproses: <x-rupiah :value="$saldo['pending_withdrawal']" /></p>
                                @if ($saldo['waiting_other'] > 0)<p class="text-amber-700">Sebagian dana masih dalam proses: <x-rupiah :value="$saldo['waiting_other']" />.</p>@endif
                            @else — @endif
                        </td>
                        <td class="px-4 py-3">{{ $u->orders_count }}</td>
                        <td class="px-4 py-3"><span class="ms-chip {{ $u->is_active ? 'ms-chip-ready' : 'bg-red-50 text-red-600' }}">{{ $u->is_active ? 'Aktif' : 'Nonaktif' }}</span></td>
                        <td class="px-4 py-3 text-right">
                            @if ($u->role !== 'admin')
                                @if ($u->is_active)<button type="button" wire:click="startDeactivation({{ $u->id }})" class="ms-btn-ghost !py-1.5 text-xs">Nonaktifkan</button>
                                @else
                                    <button type="button" wire:click="reactivate({{ $u->id }})" wire:confirm="Aktifkan kembali akun ini?" class="ms-btn-ghost !py-1.5 text-xs">Aktifkan</button>
                                    @if ($log = $moderation->get($u->id))<p class="mt-1 text-left text-xs text-ink-500">Alasan: {{ $log->reason }} @if ($log->evidence_path)<a href="{{ route('admin.user-evidence', $log->id) }}" class="ms-link">Lihat bukti</a>@endif</p>@endif
                                @endif
                            @endif
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
    <div class="mt-5">{{ $users->links('components.pagination') }}</div>
</div>
