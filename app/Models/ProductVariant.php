<?php
namespace App\Models;

use App\Models\Concerns\StoresSingleFile;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
class ProductVariant extends Model
{
    use StoresSingleFile;

    protected function singleFileFields(): array { return ['image_url' => 'product_variant_image']; }

    protected $table = 'product_variant';
    protected $fillable = ['product_id', 'name', 'image_url', 'stock', 'is_active'];
    protected function casts(): array { return ['stock' => 'integer', 'is_active' => 'boolean']; }
    public function product(): BelongsTo { return $this->belongsTo(Product::class, 'product_id'); }
    public function fandoms() { return $this->belongsToMany(Fandom::class, 'product_variant_fandom', 'product_variant_id', 'fandom_id'); }
    public function characters() { return $this->belongsToMany(FandomCharacter::class, 'product_variant_character', 'product_variant_id', 'fandom_character_id'); }
    /** Pada PO, stock adalah kuota tiap varian per batch, bukan stok fisik. */
    public function remainingForBatch(PoBatch $batch): int
    {
        $ordered = OrderItem::where('po_batch_id', $batch->id)->where('product_variant_id', $this->id)
            ->whereHas('order', fn ($q) => $q->whereNotIn('order_status', ['cancelled', 'failed']))->sum('quantity');
        return max(0, $this->stock - (int) $ordered);
    }
}
