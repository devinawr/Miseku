@props(['src', 'label' => 'Lihat gambar', 'buttonClass' => ''])
<span x-data="{ open: false }" class="inline-block">
    <button type="button" @click="open = true" aria-label="{{ $label }}" class="{{ $buttonClass }}">{{ $slot }}</button>
    <template x-teleport="body">
        <div x-show="open" x-cloak @keydown.escape.window="open = false" @click.self="open = false" class="fixed inset-0 z-[100] flex items-center justify-center bg-black/80 p-4" role="dialog" aria-modal="true" aria-label="{{ $label }}">
            <button type="button" @click="open = false" class="absolute right-5 top-5 rounded-full bg-white px-4 py-2 font-bold text-black" aria-label="Tutup gambar">Tutup</button>
            <img src="{{ $src }}" alt="{{ $label }}" class="max-h-[85vh] max-w-full rounded object-contain">
        </div>
    </template>
</span>
