<div class="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
    <x-admin-nav />
    <x-page-title title="Pengaturan & otomasi" />

    <div class="grid items-start gap-6 lg:grid-cols-12">
        <form wire:submit="save" class="ms-card space-y-4 p-5 lg:col-span-5">
            <h3 class="font-extrabold text-ink-900">Admin fee & penalti rating</h3>
            <div class="grid gap-3 sm:grid-cols-2">
                <label class="block"><span class="ms-label">Fee (%)</span><input type="number" step="0.01" wire:model="fee_percentage" class="ms-input"></label>
                <label class="block"><span class="ms-label">Fee minimum (Rp)</span><input type="number" step="100" wire:model="fee_minimum" class="ms-input"></label>
                <label class="block"><span class="ms-label">Penalti batal sukarela</span><input type="number" step="0.01" wire:model="penalty_voluntary" class="ms-input"></label>
                <label class="block"><span class="ms-label">Penalti tidak melunasi</span><input type="number" step="0.01" wire:model="penalty_settlement_timeout" class="ms-input"></label>
                <label class="block"><span class="ms-label">Penalti tidak mengirim</span><input type="number" step="0.01" wire:model="penalty_shipping_timeout" class="ms-input"></label>
                <label class="block"><span class="ms-label">Berlaku mulai (WIB)</span><input type="datetime-local" wire:model="effective_from" class="ms-input"></label>
            </div>
            @if ($errors->any())<p class="ms-error">{{ $errors->first() }}</p>@endif
            <p class="ms-hint">Fee = maks(fee% × subtotal produk, fee minimum), tidak melebihi subtotal; dipotong saat dana dilepas ke artis. Penalti mengurangi rating rata-rata per kejadian.</p>
            <button type="submit" class="ms-btn-primary w-full">Simpan sebagai pengaturan baru</button>
        </form>

        <div class="space-y-6 lg:col-span-7">
            <section class="ms-card overflow-x-auto p-5">
                <h3 class="font-extrabold text-ink-900">Riwayat pengaturan</h3>
                <table class="mt-2 w-full min-w-[560px] text-sm">
                    <thead class="text-left text-xs font-bold text-ink-500 uppercase"><tr><th class="py-2">Berlaku</th><th>Fee</th><th>Min</th><th>Penalti (sukarela / lunas / kirim)</th><th>Oleh</th></tr></thead>
                    <tbody class="divide-y divide-ink-100">
                        @foreach ($history as $h)
                            <tr class="{{ $h->id === $current->id ? 'font-bold text-brand-700' : '' }}">
                                <td class="py-2">{{ $h->effective_from?->copy()?->timezone('Asia/Jakarta')?->translatedFormat('d M Y H:i') }}</td>
                                <td>{{ rtrim(rtrim((string) $h->fee_percentage, '0'), '.') }}%</td>
                                <td><x-rupiah :value="$h->fee_minimum" /></td>
                                <td>{{ $h->penalty_voluntary }} / {{ $h->penalty_settlement_timeout }} / {{ $h->penalty_shipping_timeout }}</td>
                                <td>{{ $h->changer?->name ?? '-' }}</td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </section>
        </div>
    </div>
</div>