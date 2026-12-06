<div class="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
    <x-studio-nav />
    <x-page-title title="Usulan saya" subtitle="Usulkan event, fandom, karakter, atau jenis merchandise dan pantau persetujuan admin." />
    <div class="mb-5 flex flex-wrap gap-2">
        <button type="button" wire:click="startNew('event')" class="ms-btn-primary">+ Event</button>
        <button type="button" wire:click="startNew('fandom')" class="ms-btn-ghost">+ Fandom</button>
        <button type="button" wire:click="startNew('character')" class="ms-btn-ghost">+ Karakter</button>
        <button type="button" wire:click="startNew('type')" class="ms-btn-ghost">+ Jenis merchandise</button>
    </div>
    @if ($showForm)
        @php $title = ['event'=>'Event','fandom'=>'Fandom','character'=>'Karakter','type'=>'Jenis merchandise'][$kind]; @endphp
        <form wire:submit="save" class="ms-card mb-6 space-y-3 p-5" wire:key="proposal-form-{{ $kind }}-{{ $editingId ?? 'new' }}">
            <h2 class="text-lg font-extrabold">{{ $editingId ? 'Ubah usulan' : 'Usulkan' }} {{ $title }}</h2>
            <p class="ms-hint">{{ $editingId ? 'Simpan perubahan untuk diperiksa kembali oleh admin.' : 'Usulan akan diperiksa admin terlebih dahulu.' }}</p>
            <label class="block"><span class="ms-label">Nama {{ strtolower($title) }} <span class="text-red-600" aria-label="wajib">*</span></span><input type="text" wire:model="name" class="ms-input" maxlength="{{ $kind === 'type' ? 80 : ($kind === 'event' ? 150 : 120) }}">@error('name')<p class="ms-error">{{ $message }}</p>@enderror</label>
            @if ($kind === 'character')
                <label class="block"><span class="ms-label">Fandom <span class="text-red-600" aria-label="wajib">*</span></span><select wire:model="fandomId" class="ms-input"><option value="">Pilih fandom</option>@foreach ($fandomOptions as $f)<option value="{{ $f->id }}">{{ $f->fandom_name }}{{ $f->status === 'pending' ? ' (usulan sendiri)' : '' }}</option>@endforeach</select>@error('fandomId')<p class="ms-error">{{ $message }}</p>@enderror</label>
            @endif
            @if ($kind === 'event')
                <label class="block"><span class="ms-label">Lokasi <span class="text-red-600" aria-label="wajib">*</span></span><input wire:model="location" class="ms-input" maxlength="255">@error('location')<p class="ms-error">{{ $message }}</p>@enderror</label>
                <div class="grid gap-3 sm:grid-cols-2">
                    <label><span class="ms-label">Tanggal mulai <span class="text-red-600" aria-label="wajib">*</span></span><input type="date" wire:model="startDate" class="ms-input">@error('startDate')<p class="ms-error">{{ $message }}</p>@enderror</label>
                    <label><span class="ms-label">Tanggal selesai <span class="text-red-600" aria-label="wajib">*</span></span><input type="date" wire:model="endDate" class="ms-input">@error('endDate')<p class="ms-error">{{ $message }}</p>@enderror</label>
                </div>
            @endif
            <div class="flex flex-wrap gap-2"><button type="submit" class="ms-btn-primary" wire:loading.attr="disabled">{{ $editingId ? 'Simpan dan ajukan kembali' : 'Kirim usulan' }}</button><button type="button" wire:click="resetForm" class="ms-btn-ghost">Batal</button></div>
        </form>
    @endif
    <p class="mb-5 text-sm text-ink-500">Usulan menunggu atau ditolak dapat diubah/dihapus jika belum dipakai data lain. Untuk perubahan usulan yang sudah disetujui, hubungi admin.</p>
    @foreach ([['event','Event',$events],['fandom','Fandom',$fandoms],['character','Karakter',$characters],['type','Jenis merchandise',$types]] as [$sectionKind,$sectionTitle,$rows])
        <section class="ms-card mb-4 overflow-hidden">
            <div class="flex items-center justify-between px-5 py-4"><h2 class="font-extrabold text-ink-900">{{ $sectionTitle }}</h2><span class="ms-chip ms-chip-muted">{{ $rows->count() }}</span></div>
            <div class="divide-y divide-ink-100 border-t border-ink-100">
                @forelse ($rows as $item)
                    @php $label = match ($sectionKind) { 'event'=>$item->event_name, 'fandom'=>$item->fandom_name, 'character'=>$item->character_name, 'type'=>$item->type_name }; $statusLabel = ['pending'=>'Menunggu persetujuan','active'=>'Disetujui','approved'=>'Disetujui','rejected'=>'Ditolak'][$item->status] ?? $item->status; @endphp
                    <div class="flex flex-wrap items-start gap-3 px-5 py-4" wire:key="proposal-{{ $sectionKind }}-{{ $item->id }}">
                        <div class="min-w-0 flex-1"><p class="font-bold text-ink-900">{{ $label }}</p>
                            @if ($sectionKind !== 'event' && $item->review_note)<p class="text-sm text-ink-600">Alasan admin: {{ $item->review_note }}</p>@endif
                            @if ($sectionKind === 'character')<p class="text-sm text-ink-500">Fandom: {{ $item->fandom?->fandom_name ?? '-' }}</p>@endif
                            @if ($sectionKind === 'event')<p class="text-sm text-ink-500">{{ $item->location }} · {{ $item->start_date->translatedFormat('d M Y') }} – {{ $item->end_date->translatedFormat('d M Y') }}</p>@if ($item->review_note)<p class="text-sm text-ink-600">Catatan admin: {{ $item->review_note }}</p>@endif @endif
                            <span class="ms-chip mt-1 {{ in_array($item->status, ['active','approved'], true) ? 'bg-emerald-50 text-emerald-700' : ($item->status === 'rejected' ? 'bg-red-50 text-red-700' : 'bg-amber-50 text-amber-700') }}">{{ $statusLabel }}</span>
                        </div>
                        @if (in_array($item->status, ['pending','rejected'], true))
                            <div class="flex gap-2"><button type="button" wire:click="editProposal('{{ $sectionKind }}', {{ $item->id }})" class="ms-btn-ghost !py-2">Ubah</button><button type="button" wire:click="deleteProposal('{{ $sectionKind }}', {{ $item->id }})" wire:confirm="Hapus usulan ini? Tindakan ini tidak dapat dibatalkan." class="ms-btn-ghost !py-2 text-red-600">Hapus</button></div>
                        @endif
                    </div>
                @empty
                    <p class="px-5 py-4 text-sm text-ink-500">Belum ada usulan {{ strtolower($sectionTitle) }}.</p>
                @endforelse
            </div>
        </section>
    @endforeach
</div>
