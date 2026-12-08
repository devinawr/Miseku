<div class="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
    <x-admin-nav />
    <x-page-title title="Atribut" subtitle="Kelola fandom, karakter, dan jenis merchandise tanpa menunggu usulan artis.">
        <button type="button" wire:click="create" class="ms-btn-primary"><x-icon name="plus" class="h-4.5 w-4.5" /> Tambah {{ ['fandom' => 'fandom', 'character' => 'karakter', 'type' => 'jenis merchandise'][$tab] }}</button>
    </x-page-title>

    <div class="mb-5 flex flex-wrap gap-2" role="group" aria-label="Jenis atribut">
        @foreach (['fandom' => 'Fandom', 'character' => 'Karakter', 'type' => 'Jenis merchandise'] as $key => $label)
            <button type="button" wire:click="selectTab('{{ $key }}')" aria-pressed="{{ $tab === $key ? 'true' : 'false' }}" class="{{ $tab === $key ? 'ms-btn-primary' : 'ms-btn-ghost' }}">{{ $label }}</button>
        @endforeach
    </div>
    <p class="mb-4 text-sm text-ink-500">Hanya atribut aktif ditampilkan di sini. Usulan menunggu atau ditolak tetap dikelola di <a href="{{ route('admin.approvals') }}" wire:navigate class="font-bold text-brand-700">Persetujuan</a>.</p>

    @if ($showForm)
        <form wire:submit="save" class="ms-card mb-5 space-y-4 p-5" wire:key="form-{{ $editingKind }}-{{ $editingId ?? 'new' }}">
            <h2 class="ms-section-title">{{ $editingId ? 'Ubah' : 'Tambah' }} {{ ['fandom' => 'fandom', 'character' => 'karakter', 'type' => 'jenis merchandise'][$editingKind] }}</h2>
            @if ($editingKind === 'character')
                @if ($editingId)
                    <p class="text-sm text-ink-500">Fandom karakter yang sudah ada tidak dapat dipindahkan agar relasi produk tetap konsisten.</p>
                @else
                    <label class="block"><span class="ms-label">Fandom <span class="text-red-600">*</span></span>
                        <select wire:model="fandomId" class="ms-input"><option value="">Pilih fandom</option>@foreach ($fandoms as $fandom)<option value="{{ $fandom->id }}">{{ $fandom->fandom_name }}</option>@endforeach</select>
                        @error('fandomId')<p class="ms-error">{{ $message }}</p>@enderror
                    </label>
                @endif
            @endif
            <label class="block"><span class="ms-label">Nama <span class="text-red-600">*</span></span><input type="text" wire:model="name" maxlength="{{ $editingKind === 'type' ? 80 : 120 }}" class="ms-input" required>@error('name')<p class="ms-error">{{ $message }}</p>@enderror</label>
            @if ($editingKind === 'fandom' && $editingId)<p class="text-sm text-ink-500">Mengubah nama dapat mengubah gambar fandom yang menggunakan nama file berdasarkan nama fandom.</p>@endif
            <div class="flex flex-wrap gap-2"><button type="submit" wire:loading.attr="disabled" wire:target="save" class="ms-btn-primary">Simpan</button><button type="button" wire:click="cancel" class="ms-btn-ghost">Batal</button></div>
        </form>
    @endif
    <div class="mb-4 max-w-sm"><label class="sr-only" for="attribute-search">Cari atribut</label><input id="attribute-search" class="ms-input" type="search" wire:model.live.debounce.400ms="search" placeholder="Cari {{ ['fandom' => 'fandom', 'character' => 'karakter', 'type' => 'jenis merchandise'][$tab] }}..."></div>
    <div class="ms-card divide-y divide-ink-100 overflow-hidden">
        @forelse ($items as $item)
            <div class="flex flex-wrap items-center gap-3 p-4 sm:p-5" wire:key="{{ $tab }}-{{ $item->id }}">
                <div class="min-w-0 flex-1"><p class="font-bold text-ink-900">{{ $item->{['fandom' => 'fandom_name', 'character' => 'character_name', 'type' => 'type_name'][$tab]} }}</p>@if ($tab === 'character')<p class="text-sm text-ink-500">{{ $item->fandom?->fandom_name ?? 'Fandom tidak ditemukan' }}</p>@endif</div>
                <button type="button" wire:click="edit('{{ $tab }}', {{ $item->id }})" class="ms-btn-ghost !py-1.5 text-xs">Ubah</button>
            </div>
        @empty
            <p class="p-5 text-sm text-ink-500">Tidak ada atribut yang ditemukan.</p>
        @endforelse
    </div>
    <div class="mt-4">{{ $items->links() }}</div>
</div>
