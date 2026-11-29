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
                    <p class="text-xs text-amber-700">Periksa kepemilikan akun secara terpisah; tautan saja belum membuktikan identitas.</p>
                    <label class="ms-label" for="application-note-{{ $a->id }}">Alasan penolakan <span class="text-red-600" aria-label="wajib jika menolak">*</span> <span class="font-normal text-ink-500">jika menolak</span></label>
                    <input id="application-note-{{ $a->id }}" wire:model="applicationNotes.{{ $a->id }}" class="ms-input" placeholder="Alasan penolakan">
                    @error('applicationNotes.' . $a->id)<p class="ms-error">{{ $message }}</p>@enderror
                    <button type="button" wire:click="decideApplication({{ $a->id }}, true)" wire:confirm="Identitas artis sudah diperiksa?" class="ms-btn-primary">Setujui toko</button>
                    <button type="button" wire:click="decideApplication({{ $a->id }}, false)" class="ms-btn-ghost">Tolak</button>
                </div>
            @endforeach
        </div>
    @endif
    @if (app(\App\Services\WithdrawalEligibilityService::class)->isDemoSimulation())
        <p class="mb-4 rounded-xl bg-amber-50 p-3 text-sm font-semibold text-amber-800">Mode demo: saldo pembayaran SIM adalah simulasi, bukan dana Midtrans asli.</p>
    @endif
    <p class="mb-3 text-xs text-ink-500">Saldo dihitung dari catatan Miseku, bukan saldo Midtrans. Pengajuan diproses sudah dikurangi dari saldo bisa diajukan. Admin tetap wajib mengecek saldo Midtrans sebelum transfer.</p>
    <div class="ms-card overflow-x-auto">
        <table class="w-full min-w-[1100px] text-sm">
            <thead class="bg-ink-50 text-left text-xs font-bold text-ink-500 uppercase"><tr><th class="px-4 py-3">Nama</th><th class="px-4 py-3">Peran</th><th class="px-4 py-3">Rating</th><th class="px-4 py-3">Saldo artis</th><th class="px-4 py-3">Pesanan</th><th class="px-4 py-3">Status</th><th></th></tr></thead>
            <tbody class="divide-y divide-ink-100">
                @foreach ($users as $u)
                    <tr wire:key="u-{{ $u->id }}">
                        <td class="px-4 py-3"><b>{{ $u->name }}</b><br><span class="text-xs text-ink-500">{{ $u->email }}</span></td>
                        <td class="px-4 py-3">{{ ['admin' => 'Admin', 'artist' => 'Artis', 'buyer' => 'Pembeli'][$u->role] }}@if ($u->artistProfile)<br><a href="{{ route('artist.shop', $u->artistProfile) }}" wire:navigate class="ms-link text-xs">{{ $u->artistProfile->shop_name }}</a>@endif</td>
                        <td class="px-4 py-3 text-xs">
                            Pembeli ★ {{ number_format((float) $u->rating_as_buyer, 2) }} ({{ $u->rating_count_as_buyer }})
                            @if ($u->artistProfile)<br>Toko ★ {{ number_format((float) $u->artistProfile->rating, 2) }} ({{ $u->artistProfile->rating_count }})@endif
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
                        <td class="px-4 py-3 text-right">@if ($u->id !== auth()->id())<button type="button" wire:click="toggle({{ $u->id }})" wire:confirm="Ubah status akun {{ $u->name }}?" class="ms-btn-ghost !py-1.5 text-xs">{{ $u->is_active ? 'Nonaktifkan' : 'Aktifkan' }}</button>@endif</td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
    <div class="mt-5">{{ $users->links('components.pagination') }}</div>
</div>
