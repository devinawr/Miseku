@php
    $groups = $this->groups;
    $totals = $this->totals;
    $couriers = config('miseku.couriers');
    $needsAddress = collect($ship)->contains(fn ($s) => ($s['method'] ?? 'courier') === 'courier');
@endphp

<div class="mx-auto max-w-6xl px-4 py-8 sm:px-6 lg:px-8">
    <x-page-title title="Checkout" :subtitle="$this->offer ? 'Pesanan custom dari ' . $this->offer->artistProfile->shop_name : 'Pesanan dipisah per toko; tiap produk pre-order jadi pesanan tersendiri.'">
        <a href="{{ $this->offer ? route('custom.show', $this->offer->custom_request_id) : route('cart') }}" wire:navigate class="ms-link"><x-icon name="chevron-left" class="h-4 w-4" /> Kembali</a>
    </x-page-title>

    <div class="grid items-start gap-6 lg:grid-cols-12">
        <div class="space-y-5 lg:col-span-8">
            {{-- Ringkasan alamat; pilihan dibuka dalam dialog di halaman yang sama. --}}
            <section class="ms-card p-5" x-data="{ showAddresses: false }">
                <div class="flex items-center justify-between gap-3">
                    <h2 class="flex items-center gap-2 font-extrabold text-ink-900"><x-icon name="map-pin" class="h-5 w-5 text-brand-600" /> Alamat pengiriman</h2>
                    @if ($this->addresses->isNotEmpty())
                        <button type="button" @click="showAddresses = true" class="ms-link text-sm">Ganti alamat</button>
                    @endif
                </div>
                @php $selectedAddress = $this->addresses->firstWhere('id', $addressId); @endphp
                @if ($selectedAddress)
                    <div class="mt-3 border-t border-ink-100 pt-3 text-sm">
                        <p class="font-bold text-ink-900">{{ $selectedAddress->recipient_name }} @if($selectedAddress->recipient_phone) · {{ $selectedAddress->recipient_phone }} @endif
                            @if ($selectedAddress->is_primary)<span class="ms-chip ms-chip-ready ml-1">Utama</span>@endif
                        </p>
                        <p class="mt-1 text-ink-600">{{ $selectedAddress->one_line }}</p>
                        @unless ($selectedAddress->hasValidRecipientPhone())<p class="mt-1 text-amber-700">Nomor HP belum lengkap. Perbarui di Kelola alamat.</p>@endunless
                    </div>
                @else
                    <p class="mt-3 text-sm text-amber-800">Belum ada alamat pengiriman. <a href="{{ route('account', ['tab' => 'alamat']) }}" wire:navigate class="ms-link">Tambah alamat</a>.</p>
                @endif
                <div x-show="showAddresses" x-cloak @keydown.escape.window="showAddresses = false" @click.self="showAddresses = false"
                     class="fixed inset-0 z-[100] flex items-center justify-center bg-black/60 p-4" role="dialog" aria-modal="true" aria-labelledby="checkout-address-title">
                    <div class="w-full max-w-xl overflow-hidden rounded-2xl bg-white shadow-xl">
                        <div class="flex items-center justify-between border-b border-ink-100 px-5 py-4">
                            <h3 id="checkout-address-title" class="font-extrabold text-ink-900">Alamat pengiriman</h3>
                            <button type="button" @click="showAddresses = false" aria-label="Tutup" class="rounded-lg px-3 py-1 text-xl text-ink-500">×</button>
                        </div>
                        <div class="max-h-[60vh] space-y-2 overflow-y-auto p-5">
                            @foreach ($this->addresses as $a)
                                <div wire:key="checkout-address-{{ $a->id }}" class="rounded-xl border p-4 text-sm {{ $addressId === $a->id ? 'border-brand-500 bg-brand-50/40' : 'border-ink-200' }}">
                                  <label class="flex cursor-pointer items-start gap-3">
                                    <input type="radio" class="mt-1" wire:model.live="addressId" value="{{ $a->id }}" @change="showAddresses = false">
                                    <span class="min-w-0 flex-1">
                                        <span class="font-bold text-ink-900">{{ $a->recipient_name }} · {{ $a->recipient_phone }}</span>
                                        @if ($a->is_primary)<span class="ms-chip ms-chip-ready ml-1">Utama</span>@endif
                                        <span class="block text-xs text-ink-500">{{ $a->address_label }}</span>
                                        <span class="mt-1 block text-ink-600">{{ $a->one_line }}</span>
                                        @unless ($a->hasValidRecipientPhone())<span class="block text-amber-700">Nomor HP belum lengkap.</span>@endunless
                                    </span>
                                  </label>
                                  <div class="ml-6 mt-2 flex gap-4 text-xs font-bold">
                                    <a href="{{ route('account', ['tab' => 'alamat', 'alamat_edit' => $a->id]) }}" wire:navigate class="text-brand-700 hover:underline">Ubah alamat</a>
                                    <button type="button" wire:click="deleteCheckoutAddress({{ $a->id }})" wire:confirm="Hapus alamat ini?" class="text-red-600 hover:underline">Hapus alamat</button>
                                  </div>
                                </div>
                            @endforeach
                        </div>
                        <div class="border-t border-ink-100 p-5"><a href="{{ route('account', ['tab' => 'alamat', 'alamat_baru' => 1]) }}" wire:navigate class="ms-btn-primary w-full">+ Tambah alamat</a></div>
                    </div>
                </div>
            </section>

            @foreach ($groups as $artistId => $g)
                @php $s = $ship[$artistId] ?? []; @endphp
                <section class="ms-card overflow-hidden" wire:key="grp-{{ $artistId }}">
                    <header class="flex items-center gap-2 border-b border-ink-100 px-5 py-3.5">
                        <x-icon name="store" class="h-4.5 w-4.5 text-brand-600" />
                        <span class="font-bold text-ink-900">{{ $g['artist']->shop_name }}</span>
                        <span class="ms-chip ms-chip-muted ml-auto">{{ count($g['packages']) }} pesanan</span>
                    </header>

                    @foreach ($g['packages'] as $pkg)
                        <div class="border-b border-ink-100 px-5 py-4">
                            <p class="text-xs font-extrabold tracking-wide text-accent-600 uppercase">{{ $pkg['label'] }}</p>
                            @if ($this->offer)
                                @php $req = $this->offer->request; @endphp
                                <p class="mt-1 font-bold text-ink-900">{{ $req->design_character }} · {{ $req->merchandiseType?->type_name }}</p>
                                <p class="text-sm text-ink-500">{{ $req->quantity }} pcs · {{ $this->offer->estimated_completion_date ? 'estimasi selesai ' . $this->offer->estimated_completion_date->translatedFormat('d M Y') : 'estimasi ' . $this->offer->estimated_days . ' hari pengerjaan' }}</p>
                                @if ($this->offer->payment_scheme === 'dp')
                                    <div class="mt-2 flex flex-wrap gap-2" aria-label="Pilih skema pembayaran">
                                        <button type="button" wire:click="setCustomScheme('dp')" @class(['ms-pill', 'ms-pill-active' => $customScheme === 'dp'])>DP <x-rupiah :value="$this->offer->dp_amount" /></button>
                                        <button type="button" wire:click="setCustomScheme('full')" @class(['ms-pill', 'ms-pill-active' => $customScheme === 'full'])>Bayar penuh</button>
                                    </div>
                                    @if ($customScheme === 'dp')
                                        <p class="mt-1 text-xs text-amber-700">Sisa dilunasi setelah produksi selesai, maks. {{ config('miseku.settlement_days') }} hari. Lewat tenggat → DP hangus. Ongkir dibayar bersama DP.</p>
                                    @endif
                                @endif
                            @endif
                            @foreach ($pkg['rows'] as $row)
                                @php $p = $row['product']; $batch = $row['batch']; @endphp
                                <div class="mt-3 flex gap-3" wire:key="row-{{ $row['index'] }}">
                                    <img src="{{ $row['variant']?->image_url ?? $p->cover_url }}" class="h-16 w-16 shrink-0 rounded-xl object-cover" alt="">
                                    <div class="min-w-0 flex-1">
                                        <p class="truncate font-bold text-ink-900">{{ $p->product_name }}</p>
                                        @if ($row['variant']) <p class="text-xs font-bold text-brand-700">Varian: {{ $row['variant']->name }}</p> @endif
                                        <p class="text-sm text-ink-500">{{ $row['qty'] }} × <x-rupiah :value="$row['price']" /></p>
                                        @if ($batch)
                                            <p class="text-xs text-ink-500">PO tutup {{ $batch->closes_at?->copy()?->timezone('Asia/Jakarta')?->translatedFormat('d M Y') }} · estimasi {{ $batch->estimated_month?->translatedFormat('F Y') }}</p>
                                            @if ($batch->is_dp)
                                                <div class="mt-2 flex flex-wrap gap-2">
                                                    <button type="button" wire:click="setScheme({{ $row['index'] }}, 'dp')" @class(['ms-pill', 'ms-pill-active' => $row['scheme'] === 'dp'])>DP <x-rupiah :value="$batch->dp_amount" />/pcs</button>
                                                    <button type="button" wire:click="setScheme({{ $row['index'] }}, 'full')" @class(['ms-pill', 'ms-pill-active' => $row['scheme'] === 'full'])>Bayar penuh</button>
                                                </div>
                                                @if ($row['scheme'] === 'dp')
                                                    <p class="mt-1 text-xs text-amber-700">Sisa dilunasi setelah produksi selesai, maks. {{ config('miseku.settlement_days') }} hari. Lewat tenggat → DP hangus.</p>
                                                @endif
                                            @endif
                                        @endif
                                    </div>
                                    <p class="text-sm font-bold text-ink-900"><x-rupiah :value="$row['price'] * $row['qty']" /></p>
                                </div>
                            @endforeach
                            <div class="mt-3 flex flex-wrap justify-between gap-2 text-sm text-ink-600">
                                <span>Ongkir paket ini: <b class="text-ink-900"><x-rupiah :value="$pkg['shipping']" /></b></span>
                                <span>Total <b class="text-ink-900"><x-rupiah :value="$pkg['total']" /></b>
                                    @if ($pkg['first'] !== null) · bayar sekarang (DP) <b class="text-brand-700"><x-rupiah :value="$pkg['pay_now']" /></b>@endif
                                </span>
                            </div>
                        </div>
                    @endforeach

                    {{-- Pengiriman --}}
                    <div class="space-y-3 bg-ink-50/60 px-5 py-4">
                        <div class="flex flex-wrap gap-2">
                            <button type="button" wire:click="$set('ship.{{ $artistId }}.method', 'courier')" @class(['ms-pill', 'ms-pill-active' => ($s['method'] ?? 'courier') === 'courier'])>
                                <x-icon name="truck" class="h-4 w-4" /> Kirim kurir
                            </button>
                            @if ($g['pickupAllowed'] && $g['booths']->isNotEmpty())
                                <button type="button" wire:click="$set('ship.{{ $artistId }}.method', 'event_pickup')" @class(['ms-pill', 'ms-pill-active' => ($s['method'] ?? '') === 'event_pickup'])>
                                    <x-icon name="calendar" class="h-4 w-4" /> Ambil di booth event
                                </button>
                            @endif
                        </div>

                        @if (($s['method'] ?? 'courier') === 'courier')
                            <div class="grid gap-3 sm:grid-cols-2">
                                <label class="block">
                                    <span class="ms-label">Kurir</span>
                                    <select class="ms-select" wire:model.live="ship.{{ $artistId }}.courier">
                                        @foreach ($couriers as $code => $name)<option value="{{ $code }}">{{ $name }}</option>@endforeach
                                    </select>
                                </label>
                                <label class="block">
                                    <span class="ms-label">Layanan</span>
                                    <select class="ms-select" wire:model.live="ship.{{ $artistId }}.service" @disabled(! $g['quotes'])>
                                        @forelse ($g['quotes'] as $q)
                                            <option value="{{ $q['service'] }}">{{ $q['service'] }} · {{ $q['etd'] }}</option>
                                        @empty
                                            <option>Pilih alamat dulu</option>
                                        @endforelse
                                    </select>
                                </label>
                            </div>
                            @if ($g['error'])<p class="ms-error">{{ $g['error'] }}</p>@endif
                            @unless (app(\App\Services\ShippingService::class)->isLive())
                                <p class="ms-hint">Ongkir simulasi (RAJAONGKIR_API_KEY belum diisi) — dihitung dari jarak kota asal artis ke kota tujuan.</p>
                            @endunless
                        @else
                            <label class="block">
                                <span class="ms-label">Booth pengambilan</span>
                                <select class="ms-select" wire:model.live="ship.{{ $artistId }}.booth_id">
                                    <option value="">— pilih booth —</option>
                                    @foreach ($g['booths'] as $b)
                                        <option value="{{ $b->id }}">{{ $b->label }} · {{ $b->event->period_label }}</option>
                                    @endforeach
                                </select>
                            </label>
                            <p class="ms-hint">Tanpa ongkir. QR pengambilan muncul di halaman pesanan setelah artis menyiapkan barang. Tidak diambil sampai event berakhir → pesanan gagal & dana tidak kembali.</p>
                        @endif
                    </div>
                </section>
            @endforeach
        </div>

        {{-- Ringkasan --}}
        <aside class="ms-card sticky top-36 space-y-3 p-5 lg:col-span-4">
            <h2 class="font-extrabold text-ink-900">Ringkasan</h2>
            <dl class="space-y-2 text-sm">
                <div class="flex justify-between"><dt class="text-ink-500">Jumlah pesanan</dt><dd class="font-bold">{{ $totals['orders'] }}</dd></div>
                <div class="flex justify-between"><dt class="text-ink-500">Subtotal produk</dt><dd><x-rupiah :value="$totals['subtotal']" /></dd></div>
                <div class="flex justify-between"><dt class="text-ink-500">Ongkir</dt><dd><x-rupiah :value="$totals['shipping']" /></dd></div>
                <div class="flex justify-between border-t border-ink-100 pt-2 text-base"><dt class="font-bold">Total</dt><dd class="font-extrabold"><x-rupiah :value="$totals['total']" /></dd></div>
                @if ($totals['pay_now'] < $totals['total'])
                    <div class="flex justify-between rounded-xl bg-brand-50 px-3 py-2"><dt class="font-bold text-brand-700">Dibayar sekarang</dt><dd class="font-extrabold text-brand-700"><x-rupiah :value="$totals['pay_now']" /></dd></div>
                @endif
            </dl>
            <button type="button" wire:click="place" wire:loading.attr="disabled" class="ms-btn-primary w-full" @disabled($needsAddress && ! $addressId)>
                <span wire:loading.remove wire:target="place">Buat pesanan & bayar</span>
                <span wire:loading wire:target="place">Memproses…</span>
            </button>
            <p class="ms-hint">Tagihan berlaku {{ config('miseku.payment_expiry_hours') }} jam. Pembayaran lewat Midtrans (QRIS, e-wallet, virtual account).</p>
        </aside>
    </div>
</div>
