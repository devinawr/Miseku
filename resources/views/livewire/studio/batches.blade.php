<div class="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
    <x-studio-nav />
    <x-page-title title="Batch pre-order" subtitle="PO otomatis ditutup di tanggal tutup. Target minimum tidak tercapai → batch batal & refund pembeli diproses." />

    <div class="grid gap-4 lg:grid-cols-2">
        @forelse ($batches as $b)
            @php $pct = $b->min_order ? min(100, round($b->paid_qty / $b->min_order * 100)) : 100; @endphp
            <div class="ms-card p-5" wire:key="b-{{ $b->id }}">
                <div class="flex gap-3">
                    <img src="{{ $b->product->cover_url }}" class="h-16 w-16 rounded-xl object-cover" alt="">
                    <div class="min-w-0 flex-1">
                        <p class="truncate font-bold text-ink-900">{{ $b->product->product_name }}</p>
                        <p class="text-xs text-ink-500">Batch #{{ $b->id }} · <x-rupiah :value="$b->price_po" /> {{ $b->is_dp ? '· DP ' . \App\Support\Money::rp($b->dp_amount) : '· bayar penuh' }}</p>
                        <p class="text-xs text-ink-500">{{ $b->opens_at->copy()->timezone('Asia/Jakarta')->translatedFormat('d M') }} – {{ $b->closes_at->copy()->timezone('Asia/Jakarta')->translatedFormat('d M Y H:i') }} · estimasi {{ $b->estimated_month?->translatedFormat('F Y') }}</p>
                    </div>
                    <span class="ms-chip ms-chip-po h-fit">{{ $b->status_label }}</span>
                </div>
                <div class="mt-3">
                    <div class="flex justify-between text-xs font-bold text-ink-600">
                        <span>Terbayar {{ $b->paid_qty }} pcs @if ($b->all_qty > $b->paid_qty)(+{{ $b->all_qty - $b->paid_qty }} belum bayar)@endif</span>
                        <span>Min {{ $b->min_order ?: '-' }} · Maks {{ $b->max_slot ?: '∞' }} pcs</span>
                    </div>
                    <div class="mt-1 h-2 overflow-hidden rounded-full bg-ink-100"><div class="h-full {{ $pct >= 100 ? 'bg-emerald-500' : 'ms-gradient' }}" style="width: {{ $pct }}%"></div></div>
                </div>
                <div class="mt-4 flex flex-wrap gap-2">
                    @if ($b->batch_status === 'open')
                        <button type="button" wire:click="closeNow({{ $b->id }})" wire:confirm="Tutup PO sekarang? Tagihan yang belum dibayar akan dibatalkan." class="ms-btn-ghost">Tutup PO sekarang</button>
                    @elseif ($b->batch_status === 'closed')
                        <button type="button" wire:click="start({{ $b->id }})" class="ms-btn-primary">Mulai produksi</button>
                    @elseif ($b->batch_status === 'in_production')
                        <button type="button" wire:click="complete({{ $b->id }})" wire:confirm="Tandai produksi batch ini selesai? Pembeli DP menerima tagihan pelunasan ({{ config('miseku.settlement_days') }} hari)." class="ms-btn-primary">Produksi selesai</button>
                    @endif
                    @if (in_array($b->batch_status, ['open', 'closed', 'in_production']))
                        <button type="button" wire:click="editEstimate({{ $b->id }})" class="ms-btn-ghost">Ubah estimasi</button>
                    @endif
                    <a href="{{ route('studio.orders', ['tab' => 'po', 'batch' => $b->id]) }}" wire:navigate class="ms-btn-ghost">Pesanan</a>
                </div>
                @if ($b->estimate_change_reason)
                    <p class="mt-3 text-sm text-ink-500">Alasan perubahan terakhir: {{ $b->estimate_change_reason }}</p>
                @endif
                @if ($editingEstimateId === $b->id)
                    <div class="mt-4 space-y-3 border-t pt-4">
                        <label class="block"><span class="ms-label">Bulan dan tahun estimasi baru <span class="text-red-600" aria-label="wajib">*</span></span><input type="month" min="{{ now('Asia/Jakarta')->format('Y-m') }}" wire:model="estimateMonth" class="ms-input" required></label>
                        <p class="ms-hint">Pilih bulan dan tahun, contohnya Februari 2027.</p>
                        @error('estimateMonth') <p class="text-sm text-red-600">{{ $message }}</p> @enderror
                        <label class="block"><span class="ms-label">Alasan perubahan <span class="text-red-600" aria-label="wajib">*</span></span><textarea wire:model="estimateReason" class="ms-input" maxlength="1000"></textarea></label>
                        @error('estimateReason') <p class="text-sm text-red-600">{{ $message }}</p> @enderror
                        <button type="button" wire:click="saveEstimate" class="ms-btn-primary">Simpan dan beri tahu pembeli</button>
                        <button type="button" wire:click="$set('editingEstimateId', null)" class="ms-btn-ghost">Batal</button>
                    </div>
                @endif
            </div>
        @empty
            <x-empty-state icon="clock" title="Belum ada batch PO" description="Buat produk dengan status Pre-order dari halaman Upload produk." class="lg:col-span-2" />
        @endforelse
    </div>
</div>
