@if ($photos->isNotEmpty())
    <div class="mt-2 flex flex-wrap gap-2" aria-label="Foto ulasan">
        @foreach ($photos as $photo)
            <x-image-preview :src="$photo->url">
                <img src="{{ $photo->url }}" alt="Foto ulasan" loading="lazy" class="h-20 w-20 rounded-lg object-cover">
            </x-image-preview>
        @endforeach
    </div>
@endif
