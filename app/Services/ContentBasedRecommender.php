<?php

namespace App\Services;

use App\Models\CartItem;
use App\Models\OrderItem;
use App\Models\Product;
use App\Models\ProductView;
use App\Models\ProductVariant;
use App\Models\SearchHistory;
use App\Models\User;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;

/**
 * Rekomendasi produk — Content-Based Filtering
 * dengan Multi-Hot Encoding + Weighted Cosine Similarity (Persamaan 2.1 TA).
 *
 * 1. Representasi item
 *    Setiap produk = vektor multi-hot di atas tiga blok atribut:
 *      [karakter_1..karakter_n | fandom_1..fandom_m | jenis_1..jenis_k]
 *    Produk punya satu karakter utama serta tag karakter/fandom opsional dari
 *    varian; setiap atribut unik dinyalakan sekali dalam vektor.
 *
 * 2. Profil pengguna
 *    Vektor berdimensi sama, berisi jumlah (berbobot) atribut dari:
 *      - fandom favorit (onboarding)  → mengatasi cold start
 *      - riwayat pencarian/filter     (search_history)
 *      - produk yang dilihat          (product_view)
 *      - produk di keranjang          (cart_item)
 *      - produk yang dibeli           (order_item)
 *
 * 3. Kemiripan
 *                      Σ wᵢ·Aᵢ·Bᵢ
 *    sim(A,B) = ─────────────────────────
 *               √(Σ wᵢ·Aᵢ²) · √(Σ wᵢ·Bᵢ²)
 *    dengan wᵢ = bobot blok atribut: karakter 0,5 · fandom 0,3 · jenis 0,2.
 */
class ContentBasedRecommender
{
    /** Bobot atribut (wᵢ) — sama untuk semua dimensi dalam satu blok. */
    public const WEIGHTS = [
        'character' => 0.5,
        'fandom'    => 0.3,
        'type'      => 0.2,
    ];

    /** Seberapa kuat tiap jenis interaksi mengisi profil pengguna. */
    public const SIGNALS = [
        'favorite' => 1.5,
        'search'   => 1.0,
        'view'     => 1.0,
        'cart'     => 2.0,
        'purchase' => 3.0,
    ];

    private const LIMIT_VIEW   = 50;
    private const LIMIT_SEARCH = 30;

    /** @var array<int, array> cache profil per request */
    private array $profiles = [];

    /**
     * Profil pengguna dalam bentuk vektor jarang (sparse):
     * ['character' => [id => nilai], 'fandom' => [...], 'type' => [...], 'sources' => [...]]
     */
    public function profile(User $user): array
    {
        if (isset($this->profiles[$user->id])) {
            return $this->profiles[$user->id];
        }

        $v = ['character' => [], 'fandom' => [], 'type' => []];
        $sources = ['favorite' => 0, 'search' => 0, 'view' => 0, 'cart' => 0, 'purchase' => 0];

        $add = function (string $block, $id, float $value) use (&$v) {
            if ($id) {
                $v[$block][(int) $id] = ($v[$block][(int) $id] ?? 0) + $value;
            }
        };

        $addProduct = function (?Product $p, float $value) use ($add) {
            if (! $p) {
                return;
            }
            foreach ($this->itemAttributes($p) as $block => $ids) {
                foreach ($ids as $id) $add($block, $id, $value);
            }
        };

        // (a) fandom favorit — hanya blok fandom yang terisi
        foreach ($user->favoriteFandoms()->pluck('fandom.id') as $fandomId) {
            $add('fandom', $fandomId, self::SIGNALS['favorite']);
            $sources['favorite']++;
        }

        // (b) riwayat pencarian — kolom atribut hasil resolusi kata kunci/filter
        SearchHistory::query()
            ->where('user_id', $user->id)
            ->latest('searched_at')
            ->limit(self::LIMIT_SEARCH)
            ->get()
            ->each(function (SearchHistory $h) use ($add, &$sources) {
                $add('character', $h->fandom_character_id, self::SIGNALS['search']);
                $add('fandom', $h->fandom_id, self::SIGNALS['search']);
                $add('type', $h->merchandise_type_id, self::SIGNALS['search']);
                $sources['search']++;
            });

        // (c) produk yang dilihat
        ProductView::query()
            ->where('user_id', $user->id)
            ->latest('viewed_at')
            ->limit(self::LIMIT_VIEW)
            ->with(['product.character:id,fandom_id', 'product.variants.fandoms', 'product.variants.characters.fandom'])
            ->get()
            ->each(function (ProductView $pv) use ($addProduct, &$sources) {
                $addProduct($pv->product, self::SIGNALS['view']);
                $sources['view']++;
            });

        // Interaksi dengan varian hanya mengambil tag varian yang dipilih.
        $addSelected = function (?Product $product, ?ProductVariant $variant, $variantId, float $value) use ($add) {
            if (! $product) return;
            foreach ($this->interactionAttributes($product, $variant, $variantId) as $block => $ids) {
                foreach ($ids as $id) $add($block, $id, $value);
            }
        };

        // (d) keranjang
        CartItem::query()
            ->where('user_id', $user->id)
            ->with(['product.character:id,fandom_id', 'variant.fandoms', 'variant.characters.fandom'])
            ->get()
            ->each(function (CartItem $c) use ($addSelected, &$sources) {
                $addSelected($c->product, $c->variant, $c->product_variant_id, self::SIGNALS['cart']);
                $sources['cart']++;
            });

        // (e) pembelian (pesanan yang tidak batal/gagal)
        OrderItem::query()
            ->whereHas('order', fn ($q) => $q->where('buyer_id', $user->id)
                ->whereNotIn('order_status', ['cancelled', 'failed', 'awaiting_payment']))
            ->with(['product.character:id,fandom_id', 'variant.fandoms', 'variant.characters.fandom'])
            ->get()
            ->each(function (OrderItem $oi) use ($addSelected, &$sources) {
                $addSelected($oi->product, $oi->variant, $oi->product_variant_id ?? ($oi->variant_name ? -1 : null), self::SIGNALS['purchase']);
                $sources['purchase']++;
            });

        return $this->profiles[$user->id] = $v + ['sources' => $sources];
    }

    public function hasProfile(User $user): bool
    {
        $p = $this->profile($user);

        return $p['character'] || $p['fandom'] || $p['type'];
    }

    /**
     * Rekomendasi untuk user. Setiap produk hasil diberi atribut tambahan:
     *   ->similarity  (0..1)  dan  ->reason (kalimat singkat alasan)
     */
    public function forUser(User $user, int $limit = 8): Collection
    {
        $profile = $this->profile($user);

        if (! $this->hasProfile($user)) {
            return collect();
        }

        // Produk yang tidak perlu direkomendasikan lagi
        $exclude = collect()
            ->merge(CartItem::where('user_id', $user->id)->pluck('product_id'))
            ->merge(ProductView::where('user_id', $user->id)->pluck('product_id'))
            ->merge(DB::table('order_item')
                ->join('customer_order', 'customer_order.id', '=', 'order_item.customer_order_id')
                ->where('customer_order.buyer_id', $user->id)
                ->pluck('order_item.product_id'))
            ->unique();

        $candidates = $this->candidates()
            ->when($user->artistProfile, fn ($q) => $q->where('artist_profile_id', '!=', $user->artistProfile->id))
            ->whereNotIn('id', $exclude)
            ->get();

        return $this->rank($profile, $candidates, $limit);
    }

    /** Halaman rekomendasi: seluruh produk terlihat, skor CBF positif lebih dulu. */
    public function forUserWithFallback(User $user, int $limit = 20): Collection
    {
        $profile = $this->profile($user);
        $candidates = $this->candidates()
            ->when($user->artistProfile, fn ($q) => $q->where('artist_profile_id', '!=', $user->artistProfile->id))
            ->get();

        return $candidates->map(function (Product $p) use ($profile) {
            // Jangan membulatkan sebelum mengurutkan: skor kecil tetap di atas nol.
            $p->similarity = $this->similarity($profile, $p);
            $p->reason = $p->similarity > 0 ? $this->reason($profile, $p) : null;
            return $p;
        })->sortBy([
            ['similarity', 'desc'],
            fn ($a, $b) => (float) $b->rating <=> (float) $a->rating,
            fn ($a, $b) => $b->created_at <=> $a->created_at,
            fn ($a, $b) => $b->id <=> $a->id,
        ])->values()->take($limit);
    }

    /** Produk serupa (item-to-item): profil = vektor produk itu sendiri. */
    public function similarTo(Product $product, int $limit = 4): Collection
    {
        $profile = [];
        foreach ($this->itemAttributes($product) as $block => $ids) $profile[$block] = array_fill_keys($ids, 1.0);

        $candidates = $this->candidates()->whereKeyNot($product->id)->get();

        return $this->rank($profile, $candidates, $limit, withReason: false);
    }

    /**
     * Weighted cosine similarity antara vektor profil (A) dan vektor item (B).
     * B multi-hot → Bᵢ ∈ {0,1}, sehingga Σ wᵢ·Bᵢ² = jumlah bobot blok yang dimiliki item.
     */
    public function similarity(array $profile, Product $p): float
    {
        $normA = 0.0;
        foreach (self::WEIGHTS as $block => $w) {
            foreach ($profile[$block] ?? [] as $value) {
                $normA += $w * $value * $value;
            }
        }

        $item = $this->itemAttributes($p);

        $dot = 0.0;
        $normB = 0.0;
        foreach (self::WEIGHTS as $block => $w) {
            foreach ($item[$block] as $id) {
                $normB += $w;
                $dot += $w * ($profile[$block][$id] ?? 0);
            }
        }

        if ($normA <= 0 || $normB <= 0) {
            return 0.0;
        }

        return $dot / (sqrt($normA) * sqrt($normB));
    }

    /** Satu atribut dihitung sekali walaupun muncul pada beberapa varian. */
    private function itemAttributes(Product $p): array
    {
        $p->loadMissing(['character', 'variants.fandoms', 'variants.characters.fandom']);
        $out = ['character' => [$p->fandom_character_id], 'fandom' => [$p->character?->fandom_id], 'type' => [$p->merchandise_type_id]];
        foreach ($p->variants as $variant) {
            foreach ($variant->fandoms as $f) if ($f->status === 'active') $out['fandom'][] = $f->id;
            foreach ($variant->characters as $c) if ($c->status === 'active' && $c->fandom?->status === 'active') {
                $out['character'][] = $c->id; $out['fandom'][] = $c->fandom_id;
            }
        }
        foreach ($out as $block => $ids) $out[$block] = array_values(array_unique(array_filter($ids)));
        return $out;
    }

    /** Produk tanpa varian: atribut utama. Varian terhapus: hanya jenis, bukan tag varian lain. */
    private function interactionAttributes(Product $product, ?ProductVariant $variant, $variantId): array
    {
        $out = ['character' => [], 'fandom' => [], 'type' => array_filter([$product->merchandise_type_id])];
        if (! $variantId) {
            $product->loadMissing('character');
            $out['character'][] = $product->fandom_character_id;
            $out['fandom'][] = $product->character?->fandom_id;
        } elseif ($variant && (int) $variant->product_id === (int) $product->id) {
            $variant->loadMissing(['fandoms', 'characters.fandom']);
            foreach ($variant->fandoms as $f) if ($f->status === 'active') $out['fandom'][] = $f->id;
            foreach ($variant->characters as $c) if ($c->status === 'active' && $c->fandom?->status === 'active') {
                $out['character'][] = $c->id;
                $out['fandom'][] = $c->fandom_id;
            }
        }
        foreach ($out as $block => $ids) $out[$block] = array_values(array_unique(array_filter($ids)));
        return $out;
    }

    private function candidates()
    {
        return Product::query()
            ->visible()
            ->with(['primaryImage', 'openBatch', 'artistProfile', 'merchandiseType', 'character.fandom', 'variants.fandoms', 'variants.characters.fandom']);
    }

    private function rank(array $profile, Collection $candidates, int $limit, bool $withReason = true): Collection
    {
        return $candidates
            ->map(function (Product $p) use ($profile, $withReason) {
                $p->similarity = round($this->similarity($profile, $p), 4);
                if ($withReason) {
                    $p->reason = $this->reason($profile, $p);
                }

                return $p;
            })
            ->filter(fn (Product $p) => $p->similarity > 0)
            // skor sama → yang rating-nya lebih tinggi, lalu yang terbaru
            ->sortBy([
                ['similarity', 'desc'],
                fn ($a, $b) => (float) $b->rating <=> (float) $a->rating,
                fn ($a, $b) => $b->created_at <=> $a->created_at,
            ])
            ->values()
            ->take($limit);
    }

    /** Atribut dengan kontribusi terbesar → dijadikan alasan yang tampil di kartu. */
    private function reason(array $profile, Product $p): string
    {
        $item = $this->itemAttributes($p);
        $contrib = [];
        foreach (self::WEIGHTS as $block => $weight) {
            $contrib[$block] = $weight * array_sum(array_map(fn ($id) => $profile[$block][$id] ?? 0, $item[$block]));
        }

        arsort($contrib);

        return match (array_key_first($contrib)) {
            'character' => 'Sesuai karakter yang kamu sukai',
            'fandom'    => 'Sesuai fandom yang kamu sukai',
            default     => 'Kamu sering lihat ' . $p->merchandiseType?->type_name,
        };
    }

    /**
     * Ringkasan profil untuk ditampilkan ke user (halaman akun):
     * atribut teratas tiap blok beserta persentase relatifnya.
     */
    public function summary(User $user, int $top = 4): array
    {
        $profile = $this->profile($user);

        $names = [
            'character' => DB::table('fandom_character')->whereIn('id', array_keys($profile['character']))->pluck('character_name', 'id'),
            'fandom'    => DB::table('fandom')->whereIn('id', array_keys($profile['fandom']))->pluck('fandom_name', 'id'),
            'type'      => DB::table('merchandise_type')->whereIn('id', array_keys($profile['type']))->pluck('type_name', 'id'),
        ];

        $out = [];
        foreach (['character', 'fandom', 'type'] as $block) {
            $values = $profile[$block];
            arsort($values);
            $max = max($values ?: [1]);
            $out[$block] = collect($values)->take($top)->map(fn ($v, $id) => [
                'name'    => $names[$block][$id] ?? '—',
                'value'   => round($v, 1),
                'percent' => (int) round($v / $max * 100),
            ])->values()->all();
        }

        return $out + ['sources' => $profile['sources']];
    }
}
