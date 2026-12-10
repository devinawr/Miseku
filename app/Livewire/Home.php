<?php

namespace App\Livewire;

use App\Models\ArtistProfile;
use App\Models\Fandom;
use App\Models\Product;
use App\Services\ContentBasedRecommender;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\Auth;
use Livewire\Attributes\Computed;
use Livewire\Attributes\Layout;
use Livewire\Attributes\Title;
use Livewire\Component;

/**
 * Beranda — konten bisnis langsung di depan (masukan dosen):
 * banner slider → fandom → rekomendasi CBF → pre-order → produk baru → toko.
 */
#[Layout('components.layouts.app')]
#[Title('Beranda')]
class Home extends Component
{
    private const MAX_FANDOM_BANNERS = 5;

    private const WITH = ['primaryImage', 'openBatch', 'artistProfile', 'merchandiseType', 'character.fandom'];

    /** Banner populer, PO terbuka, produk terbaru, dan fandom sesuai profil minat. */
    #[Computed]
    public function slides(): array
    {
        $ownShop = Auth::check() ? Auth::user()->artistProfile?->id : null;
        $base = fn () => Product::visible()->with(self::WITH)
            ->whereHas('primaryImage', fn ($q) => $q->whereNotNull('url')->where('url', '!=', ''))
            ->when($ownShop, fn ($q) => $q->where('artist_profile_id', '!=', $ownShop))
            ->orderByDesc('rating')->orderByDesc('rating_count')
            ->orderByDesc('created_at')->orderByDesc('id');

        $fandomGroups = [];
        if (Auth::check()) {
            // Gunakan sinyal fandom dari profil CBF yang sudah ada, bukan path gambar tetap.
            $interest = app(ContentBasedRecommender::class)->profile(Auth::user())['fandom'] ?? [];
            arsort($interest);
            $fandoms = Fandom::active()->whereIn('id', array_keys($interest))->get()->keyBy('id');
            foreach ($interest as $id => $weight) {
                if ($weight <= 0 || ! isset($fandoms[$id])) continue;
                $products = $base()->whereHas('character', fn ($q) => $q->where('fandom_id', $id))->take(30)->get()
                    ->filter(fn (Product $p) => filled($p->primaryImage?->url))->values();
                if ($products->isEmpty()) continue;
                $fandomGroups[] = ['id' => (int) $id, 'name' => $fandoms[$id]->fandom_name, 'products' => $products];
                if (count($fandomGroups) >= self::MAX_FANDOM_BANNERS) break;
            }
        }

        // Gunakan kumpulan yang sama dengan bagian Produk populer di beranda.
        $popular = $this->popularProducts;
        $preorders = $base()->where('availability_type', 'pre_order')
            ->whereHas('batches', fn ($query) => $query->open())
            ->take(30)->get();
        // Produk yang paling baru dibuat; tidak perlu mengubah struktur database.
        $latest = $base()->reorder()->orderByDesc('created_at')->orderByDesc('id')->take(30)->get();
        return self::composeBannerSlides($fandomGroups, $popular, $preorders, $latest, (int) now('Asia/Jakarta')->format('z'));
    }

    /** Maksimal tiga foto per banner; kategori kosong tidak ditampilkan. */
    public static function composeBannerSlides(array $fandomGroups, Collection $popular, Collection $preorders, Collection $latest, int $day): array
    {
        $select = static function (Collection $items) use ($day): Collection {
            $items = $items->filter(fn (Product $p) => filled($p->primaryImage?->url))->unique('id')->values();
            if ($items->isEmpty()) return $items;
            $offset = $day % $items->count();
            return $items->slice($offset)->concat($items->take($offset))->take(3)->values();
        };

        $slides = [];
        // Urutan populer tidak dirotasi: selalu dari pesanan terbanyak ke tersedikit.
        $products = $popular->filter(fn (Product $p) => filled($p->primaryImage?->url))->unique('id')->take(3)->values();
        if ($products->isNotEmpty()) {
            $slides[] = ['products' => $products, 'title' => 'Produk populer',
                'subtitle' => 'Paling banyak dipesan', 'kind' => 'popular', 'fandom_id' => null];
        }
        $products = $select($preorders);
        if ($products->isNotEmpty()) {
            $slides[] = ['products' => $products, 'title' => 'Pre-order dibuka',
                'subtitle' => 'Temukan pre-order yang sedang dibuka', 'kind' => 'preorder', 'fandom_id' => null];
        }
        $products = $select($latest);
        if ($products->isNotEmpty()) {
            $slides[] = ['products' => $products, 'title' => 'Produk terbaru',
                'subtitle' => 'Merch yang baru hadir di Miseku', 'kind' => 'latest', 'fandom_id' => null];
        }
        $shownFandoms = 0;
        foreach ($fandomGroups as $group) {
            $products = $select($group['products']);
            if ($products->isEmpty()) continue;
            $slides[] = ['products' => $products, 'title' => $group['name'],
                'subtitle' => 'Merch sesuai minatmu', 'kind' => 'fandom', 'fandom_id' => $group['id']];
            if (++$shownFandoms >= self::MAX_FANDOM_BANNERS) break;
        }
        return $slides;
    }

    /** Daftar populer yang juga menjadi sumber tiga foto banner. */
    #[Computed]
    public function popularProducts(): Collection
    {
        return Product::visible()->with(self::WITH)->withPopularImage()
            ->popularByOrders()->take(10)->get();
    }

    private function favoriteIds(): Collection
    {
        return Auth::check() ? Auth::user()->favoriteFandoms()->pluck('fandom.id') : collect();
    }

    /** Rekomendasi CBF (login) atau produk terpopuler (tamu / belum ada jejak). */
    #[Computed]
    public function rekomendasi(): array
    {
        if (Auth::check()) {
            $items = app(ContentBasedRecommender::class)->forUser(Auth::user(), 10);

            if ($items->isNotEmpty()) {
                // Kalau hasil CBF kurang dari 1 baris penuh, lengkapi dengan produk populer
                // (ditandai berbeda) supaya beranda tidak terlihat kosong.
                if ($items->count() < 10) {
                    $own = Auth::user()->artistProfile?->id;
                    $filler = Product::visible()->with(self::WITH)
                        ->whereNotIn('id', $items->pluck('id'))
                        ->when($own, fn ($q) => $q->where('artist_profile_id', '!=', $own))
                        ->withPopularImage()->popularByOrders()
                        ->take(10 - $items->count())->get()
                        ->each(fn ($p) => $p->reason = 'Populer di Miseku');
                    $items = $items->concat($filler)->values();
                }

                return ['items' => $items, 'personal' => true];
            }
        }

        return [
            'items'    => $this->popularProducts,
            'personal' => false,
        ];
    }

    #[Computed]
    public function needsOnboarding(): bool
    {
        return Auth::check() && ! Auth::user()->isAdmin() && $this->favoriteIds()->isEmpty();
    }

    #[Computed]
    public function preOrderBuka()
    {
        return Product::visible()->with(self::WITH)
            ->where('availability_type', 'pre_order')
            ->whereHas('batches', fn ($q) => $q->open())
            ->get()
            ->sortBy(fn (Product $p) => $p->openBatch?->closes_at)
            ->take(5)
            ->values();
    }

    #[Computed]
    public function terbaru()
    {
        return Product::visible()->with(self::WITH)->latest('created_at')->take(10)->get();
    }

    /** Fandom aktif, diurutkan dari yang produknya paling banyak (untuk baris pintasan). */
    #[Computed]
    public function fandomPopuler()
    {
        $jumlahProduk = Product::query()
            ->visible()
            ->join('fandom_character', 'fandom_character.id', '=', 'product.fandom_character_id')
            ->whereColumn('fandom_character.fandom_id', 'fandom.id')
            ->selectRaw('count(*)');

        return Fandom::active()
            ->select('fandom.id', 'fandom.fandom_name')
            ->selectSub($jumlahProduk, 'product_count')
            ->orderByDesc('product_count')
            ->get();
    }

    #[Computed]
    public function tokoPilihan()
    {
        return ArtistProfile::query()
            // Tanpa ->take() di dalam eager load: Laravel akan memakai ROW_NUMBER() OVER(),
            // yang tidak didukung MySQL 5.7 / MariaDB lama (XAMPP). Dibatasi 3 di PHP saja.
            ->with(['user', 'banner', 'products' => fn ($q) => $q->visible()->with('primaryImage')->latest('created_at')])
            ->withCount(['products as product_count' => fn ($q) => $q->visible()])
            ->orderByDesc('rating')
            ->take(3)
            ->get()
            ->each(fn ($shop) => $shop->setRelation('products', $shop->products->take(3)->values()));
    }

    public function render()
    {
        return view('livewire.home');
    }
}
