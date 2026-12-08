<div class="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
    <x-admin-nav />
    <x-page-title title="Transaksi & refund" subtitle="Pantau pesanan dan pembayaran. Refund diproses manual oleh admin setelah memenuhi batas waktu dan rekening tersedia.">
        @if ($tab !== 'refund')<input type="search" wire:model.live.debounce.300ms="q" class="ms-input w-64" placeholder="Cari kode / pembeli…">@endif
    </x-page-title>
    <div class="mb-4 flex flex-wrap gap-1.5">
        @foreach (['pesanan' => 'Pesanan', 'pembayaran' => 'Pembayaran', 'refund' => 'Refund'] as $k => $label)
            <button type="button" wire:click="$set('tab', '{{ $k }}')" @class(['ms-tab', 'ms-tab-active' => $tab === $k])>{{ $label }}</button>
        @endforeach
        @if ($tab === 'pesanan')
            <select wire:model.live="status" class="ms-select ml-auto w-52"><option value="">Semua status</option>@foreach ($statuses as $k => $l)<option value="{{ $k }}">{{ $l }}</option>@endforeach</select>
        @endif
    </div>

    <div class="ms-card overflow-x-auto">
        @if ($tab === 'pesanan')
            <table class="w-full min-w-[800px] text-sm">
                <thead class="bg-ink-50 text-left text-xs font-bold text-ink-500 uppercase"><tr><th class="px-4 py-3">Kode</th><th class="px-4 py-3">Pembeli → Toko</th><th class="px-4 py-3">Jenis</th><th class="px-4 py-3 text-right">Total</th><th class="px-4 py-3 text-right">Admin fee</th><th class="px-4 py-3">Status</th></tr></thead>
                <tbody class="divide-y divide-ink-100">
                    @foreach ($orders as $o)
                        <tr wire:key="ao-{{ $o->id }}">
                            <td class="px-4 py-3"><a href="{{ route('orders.show', $o) }}" wire:navigate class="font-mono text-xs font-bold text-brand-700 hover:underline">{{ $o->order_code }}</a><br><span class="text-xs text-ink-400">{{ $o->created_at->copy()->timezone('Asia/Jakarta')->translatedFormat('d M Y H:i') . ' WIB' }}</span></td>
                            <td class="px-4 py-3">{{ $o->buyer->name }} → {{ $o->artistProfile->shop_name }}</td>
                            <td class="px-4 py-3">{{ $o->type_label }}{{ $o->isDp() ? ' · DP' : '' }}</td>
                            <td class="px-4 py-3 text-right font-bold"><x-rupiah :value="$o->total_amount" /></td>
                            <td class="px-4 py-3 text-right"><x-rupiah :value="$o->admin_fee" /></td>
                            <td class="px-4 py-3"><x-order-status :order="$o" />
                                @if ($o->order_status === 'shipped' && $o->shipping_method === 'courier')
                                    @if ($o->delivered_at)<p class="mt-1 text-xs">Tiba dicatat: {{ $o->delivered_at->copy()->timezone('Asia/Jakarta')->translatedFormat('d M Y H:i') . ' WIB' }}</p>@endif

                                @endif
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
            <div class="p-4">{{ $orders->links('components.pagination') }}</div>
        @elseif ($tab === 'pembayaran')
            <table class="w-full min-w-[760px] text-sm">
                <thead class="bg-ink-50 text-left text-xs font-bold text-ink-500 uppercase"><tr><th class="px-4 py-3">Midtrans order ID</th><th class="px-4 py-3">Pembeli</th><th class="px-4 py-3">Jenis</th><th class="px-4 py-3">Metode</th><th class="px-4 py-3 text-right">Jumlah</th><th class="px-4 py-3">Status</th></tr></thead>
                <tbody class="divide-y divide-ink-100">
                    @foreach ($payments as $p)
                        <tr wire:key="pp-{{ $p->id }}">
                            <td class="px-4 py-3 font-mono text-xs">{{ $p->midtrans_order_id }}<br><span class="text-ink-400">{{ $p->midtrans_transaction_id }}</span></td>
                            <td class="px-4 py-3">{{ $p->order?->buyer?->name }}</td>
                            <td class="px-4 py-3">{{ $p->type_label }}</td>
                            <td class="px-4 py-3">{{ $p->payment_method ?: '-' }}</td>
                            <td class="px-4 py-3 text-right font-bold"><x-rupiah :value="$p->amount" /></td>
                            <td class="px-4 py-3">{{ $p->status_label }}<br><span class="text-xs text-ink-400">{{ ($p->paid_at ?? $p->created_at)->copy()->timezone('Asia/Jakarta')->translatedFormat('d M Y H:i') . ' WIB' }}</span></td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
            <div class="p-4">{{ $payments->links('components.pagination') }}</div>
        @else
            <div class="divide-y divide-ink-100">
                @forelse ($refunds as $r)
                    @php
                        $manualPending = $r->payment_status === 'pending' && $r->refund_method === 'manual_transfer';
                        $refundReadyAt = $manualPending ? app(\App\Services\RefundService::class)->readyAt($r) : null;
                        $canTransfer = $manualPending && $refundReadyAt && now()->gte($refundReadyAt) && $r->refundBankAccount;
                    @endphp
                    <div class="grid gap-3 px-5 py-4 text-sm lg:grid-cols-[minmax(0,1fr)_minmax(0,32rem)] lg:items-center" wire:key="rf-{{ $r->id }}">
                        <div class="min-w-0 flex-1 space-y-1">
                            <p class="break-words"><b><x-rupiah :value="$r->amount" /></b> ke {{ $r->order?->buyer?->name }} ({{ $r->order?->buyer?->email }}) · <a href="{{ route('orders.show', $r->order) }}" wire:navigate class="ms-link font-mono text-xs">{{ $r->order?->order_code }}</a></p>
                            <p class="text-xs text-ink-500">{{ $r->refund_method === 'manual_transfer' ? 'Transfer manual' : 'Midtrans API' }} · {{ $r->created_at->copy()->timezone('Asia/Jakarta')->translatedFormat('d M Y H:i') }} WIB · {{ $r->status_label }}</p>
                            @if ($manualPending)
                                <p class="text-xs {{ $refundReadyAt && now()->gte($refundReadyAt) ? 'text-emerald-700' : 'text-amber-700' }}">{{ $refundReadyAt ? (now()->gte($refundReadyAt) ? 'Memenuhi batas waktu sejak pembayaran.' : 'Transfer dapat dilakukan mulai ' . $refundReadyAt->copy()->timezone('Asia/Jakarta')->translatedFormat('d M Y H:i') . ' WIB.') : 'Waktu pembayaran atau kalender kerja belum tersedia; periksa data pembayaran.' }}</p>
                                @if ($r->refundBankAccount)
                                    <p class="break-words text-xs text-ink-700">Rekening pembeli: <b>{{ $r->refundBankAccount->bank_name }} · {{ $r->refundBankAccount->account_number }} · a.n. {{ $r->refundBankAccount->account_name }}</b>. Verifikasi sebelum transfer.</p>
                                @else
                                    <p class="text-xs text-amber-700">Pembeli belum mengisi rekening untuk refund ini.</p>
                                @endif
                            @endif
                            @if ($r->refund_proof)<x-image-preview :src="$r->refund_proof" label="Bukti transfer refund" button-class="ms-link text-xs">Bukti transfer</x-image-preview>@endif
                        </div>
                        @if ($manualPending)
                            <div class="flex min-w-0 flex-wrap items-center gap-2 lg:justify-end">
                                @if (! $r->refundBankAccount)
                                    <a href="{{ route('chat', ['with' => $r->order->buyer_id, 'pesanan' => $r->customer_order_id]) }}" wire:navigate class="ms-btn-ghost !py-1.5 text-xs">Minta rekening pembeli</a>
                                @endif
                                <div>
                                    <label for="proof-{{ $r->id }}" class="sr-only">Bukti transfer refund</label>
                                    <input id="proof-{{ $r->id }}" type="file" wire:model="proof.{{ $r->id }}" accept="image/*" class="block max-w-[210px] text-xs text-ink-700 file:mr-2 file:rounded-lg file:border-0 file:bg-ink-100 file:px-3 file:py-2 file:text-xs file:font-semibold">
                                    <span wire:loading wire:target="proof.{{ $r->id }}" class="text-xs text-ink-500">Mengunggah…</span>
                                    @error('proof.' . $r->id)<p class="ms-error">{{ $message }}</p>@enderror
                                </div>
                                <button type="button" wire:click="completeRefund({{ $r->id }})" wire:loading.attr="disabled" wire:target="proof.{{ $r->id }},completeRefund" @disabled(! $canTransfer) class="ms-btn-primary !py-1.5 text-xs disabled:cursor-not-allowed disabled:opacity-50">Tandai sudah ditransfer</button>
                                @if (! $canTransfer)<p class="w-full text-xs text-ink-500 lg:text-right">Bukti bisa dipilih lebih awal; transfer hanya setelah waktu dan rekening tersedia.</p>@endif
                            </div>
                        @endif
                    </div>
                @empty
                    <p class="px-5 py-10 text-center text-sm text-ink-500">Belum ada refund.</p>
                @endforelse
            </div>
            <div class="p-4">{{ $refunds->links('components.pagination') }}</div>
        @endif
    </div>
</div>
