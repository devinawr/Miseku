@php
    $tabs = ['pending' => 'Menunggu', 'rejected' => 'Ditolak', 'active' => 'Disetujui'];
    $total = array_sum($this->pendingCounts);
    $sections = [
        ['kind' => 'fandom', 'title' => 'Fandom', 'icon' => 'sparkles', 'rows' => $this->fandoms,
            'name' => fn ($r) => $r->fandom_name, 'meta' => fn ($r) => $r->characters_count . ' karakter'],
        ['kind' => 'character', 'title' => 'Karakter', 'icon' => 'user', 'rows' => $this->characters,
            'name' => fn ($r) => $r->character_name,
            'meta' => fn ($r) => 'Fandom ' . $r->fandom?->fandom_name . ($r->fandom?->status === 'pending' ? ' (fandom juga masih usulan)' : '')],
        ['kind' => 'type', 'title' => 'Jenis merchandise', 'icon' => 'squares', 'rows' => $this->types,
            'name' => fn ($r) => $r->type_name, 'meta' => fn ($r) => null],
    ];
@endphp

<div class="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
    <x-admin-nav />
    <h1 class="text-2xl font-extrabold tracking-tight text-ink-900 sm:text-3xl">Persetujuan usulan</h1>
    <p class="mt-1 text-sm text-ink-500">
        Usulan fandom, karakter, jenis merchandise, dan event dari artis. Produk yang memakai usulan baru
        tampil di katalog setelah usulannya disetujui.
    </p>

    <div class="mt-6 flex flex-wrap gap-2">
        @foreach ($tabs as $key => $label)
            <button type="button" wire:click="$set('status', '{{ $key }}')" @class([
                'inline-flex items-center gap-2 rounded-full px-4 py-2 text-sm font-bold transition',
                'ms-gradient text-white' => $status === $key,
                'bg-white text-ink-700 ring-1 ring-ink-200 hover:text-brand-700' => $status !== $key,
            ])>
                {{ $label }}
                @if ($key === 'pending' && $total)
                    <span class="rounded-full bg-white px-2 text-xs text-brand-700">{{ $total }}</span>
                @endif
            </button>
        @endforeach
    </div>

    <div class="mt-6 space-y-6">
        @foreach ($sections as $sec)
            <section class="ms-card overflow-hidden" wire:key="sec-{{ $sec['kind'] }}">
                <div class="flex items-center gap-2 border-b border-ink-100 px-5 py-4">
                    <x-icon :name="$sec['icon']" class="h-5 w-5 text-brand-600" />
                    <h2 class="font-extrabold text-ink-900">{{ $sec['title'] }}</h2>
                    <span class="ms-pill ml-auto">{{ $sec['rows']->count() }}</span>
                </div>

                @forelse ($sec['rows'] as $row)
                    @php $used = $this->productsUsing($sec['kind'], $row->id); @endphp
                    <div class="flex flex-wrap items-center gap-4 border-b border-ink-100 px-5 py-3.5 last:border-0" wire:key="{{ $sec['kind'] }}-{{ $row->id }}">
                        <div class="min-w-0 flex-1 basis-60">
                            <p class="font-bold text-ink-900">{{ ($sec['name'])($row) }}</p>
                            @if ($status === 'pending')
                                @php $similar = $this->similar($sec['kind'], $row); @endphp
                                <p class="text-xs text-ink-500">{{ $similar ? 'Nama mirip yang sudah ada: '.implode(', ', $similar) : 'Tidak ditemukan nama mirip; periksa daftar sebelum memutuskan.' }}</p>
                            @elseif ($row->review_note)
                                <p class="text-xs text-ink-600">Alasan: {{ $row->review_note }}</p>
                            @endif
                            <p class="text-xs text-ink-500">
                                @if ($m = ($sec['meta'])($row)) {{ $m }} · @endif
                                Diusulkan oleh {{ $row->proposer?->name ?? 'admin / data awal' }} ·
                                dipakai {{ $used }} produk
                            </p>
                        </div>
                        @if ($row->status === 'pending')
                        <div class="w-full sm:w-60">
                            <label class="text-xs text-ink-600">Alasan jika ditolak <span class="text-red-600">*</span></label>
                            <input wire:model="masterNotes.{{ $sec['kind'] }}.{{ $row->id }}" class="ms-input !py-2" maxlength="1000" placeholder="Alasan penolakan">
                            @error('masterNotes.' . $sec['kind'] . '.' . $row->id)<p class="ms-error">{{ $message }}</p>@enderror
                        </div>
                        <div class="flex gap-2">
                            @if ($row->status === 'pending')
                                <button type="button" wire:click="approve('{{ $sec['kind'] }}', {{ $row->id }})" class="ms-btn-primary !px-4 !py-2 text-sm">
                                    <x-icon name="check" class="h-4 w-4" stroke="2.4" /> Setujui
                                </button>
                            @endif
                            @if ($row->status === 'pending')
                                <button type="button" wire:click="reject('{{ $sec['kind'] }}', {{ $row->id }})"
                                        wire:confirm="Tolak usulan ini?{{ $used ? ' ' . $used . ' produk yang memakainya akan tetap tersembunyi.' : '' }}"
                                        class="ms-btn-ghost !px-4 !py-2 text-sm hover:text-red-600">
                                    <x-icon name="x" class="h-4 w-4" stroke="2.4" /> Tolak
                                </button>
                            @endif
                        </div>
                        @endif
                    </div>
                @empty
                    <p class="px-5 py-6 text-sm text-ink-500">Tidak ada data.</p>
                @endforelse
            </section>
        @endforeach
        <section class="ms-card overflow-hidden">
            <div class="flex items-center gap-2 border-b border-ink-100 px-5 py-4">
                <x-icon name="calendar" class="h-5 w-5 text-brand-600" />
                <h2 class="font-extrabold text-ink-900">Event</h2>
                <span class="ms-pill ml-auto">{{ $this->eventProposals->count() }}</span>
            </div>
            @forelse ($this->eventProposals as $proposal)
                <div class="space-y-2 border-b border-ink-100 px-5 py-4 last:border-0" wire:key="event-proposal-{{ $proposal->id }}">
                    <p class="font-bold text-ink-900">{{ $proposal->event_name }}</p>
                    <p class="text-xs text-ink-500">Diusulkan oleh {{ $proposal->artistProfile?->shop_name ?? 'Toko tidak tersedia' }} · {{ $proposal->location }} · {{ $proposal->start_date->format('d M Y') }} – {{ $proposal->end_date->format('d M Y') }}</p>
                    @if ($status === 'pending')
                        @php $similarEvents = $this->similar('event', $proposal); @endphp
                        <p class="text-xs text-ink-500">{{ $similarEvents ? 'Event mirip yang sudah ada: '.implode(', ', $similarEvents) : 'Tidak ditemukan nama event mirip; periksa tanggal dan lokasi.' }}</p>
                        <label class="ms-label" for="approval-event-note-{{ $proposal->id }}">Alasan penolakan <span class="text-red-600" aria-label="wajib jika menolak">*</span> <span class="font-normal text-ink-500">jika menolak</span></label>
                        <input id="approval-event-note-{{ $proposal->id }}" wire:model="proposalNotes.{{ $proposal->id }}" class="ms-input" placeholder="Alasan penolakan">
                        @error('proposalNotes.' . $proposal->id)<p class="ms-error">{{ $message }}</p>@enderror
                        <div class="flex gap-2">
                            <button type="button" wire:click="decideProposal({{ $proposal->id }}, true)" class="ms-btn-primary !px-4 !py-2 text-sm">Setujui</button>
                            <button type="button" wire:click="decideProposal({{ $proposal->id }}, false)" class="ms-btn-ghost !px-4 !py-2 text-sm">Tolak</button>
                        </div>
                    @elseif ($proposal->review_note)
                        <p class="text-sm text-ink-500">Catatan: {{ $proposal->review_note }}</p>
                    @endif
                </div>
            @empty <p class="px-5 py-6 text-sm text-ink-500">Tidak ada usulan event.</p> @endforelse
        </section>
    </div>
</div>
