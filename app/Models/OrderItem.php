<?php

namespace App\Models;

use App\Models\Concerns\StoresSingleFile;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class OrderItem extends Model
{
    use StoresSingleFile;

    protected function singleFileFields(): array { return ['variant_image_url' => 'order_item_variant_image']; }

    protected $table = 'order_item';

    public $timestamps = false;

    protected $fillable = ['customer_order_id', 'product_id', 'po_batch_id', 'product_variant_id', 'variant_name', 'variant_image_url', 'quantity', 'unit_price', 'subtotal'];

    protected function casts(): array
    {
        return ['quantity' => 'integer', 'unit_price' => 'decimal:2', 'subtotal' => 'decimal:2'];
    }

    public function order(): BelongsTo
    {
        return $this->belongsTo(CustomerOrder::class, 'customer_order_id');
    }

    public function product(): BelongsTo
    {
        return $this->belongsTo(Product::class, 'product_id');
    }

    public function variant(): BelongsTo
    {
        return $this->belongsTo(ProductVariant::class, 'product_variant_id');
    }

    public function batch(): BelongsTo
    {
        return $this->belongsTo(PoBatch::class, 'po_batch_id');
    }
}
