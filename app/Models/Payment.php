<?php

namespace App\Models;

use App\Models\Concerns\StoresSingleFile;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasOne;

/** Baris tagihan / pembayaran / refund per pesanan (DP & pelunasan = 2 baris, 1 order). */
class Payment extends Model
{
    use StoresSingleFile;

    protected function singleFileFields(): array { return ['refund_proof' => 'payment_refund_proof']; }

    protected $table = 'payment';

    protected $fillable = [
        'customer_order_id', 'payment_type', 'amount', 'payment_method', 'midtrans_order_id',
        'source_payment_id', 'midtrans_transaction_id', 'midtrans_settled_at', 'snap_token', 'snap_token_expires_at', 'refund_method', 'refund_proof', 'payment_status', 'paid_at',
    ];

    protected function casts(): array
    {
        return ['amount' => 'decimal:2', 'paid_at' => 'datetime', 'midtrans_settled_at' => 'datetime', 'snap_token' => 'encrypted', 'snap_token_expires_at' => 'datetime'];
    }

    public const TYPE_LABELS = ['dp' => 'DP', 'settlement' => 'Pelunasan', 'full' => 'Bayar penuh', 'refund' => 'Refund'];

    public const STATUS_LABELS = [
        'pending' => 'Menunggu pembayaran', 'success' => 'Berhasil', 'failed' => 'Gagal',
        'expired' => 'Kedaluwarsa', 'refunded' => 'Sudah direfund',
    ];

    public function order(): BelongsTo
    {
        return $this->belongsTo(CustomerOrder::class, 'customer_order_id');
    }

    public function sourcePayment(): BelongsTo
    {
        return $this->belongsTo(Payment::class, 'source_payment_id');
    }

    public function refundBankAccount(): HasOne
    {
        return $this->hasOne(RefundBankAccount::class, 'payment_id');
    }

    public function getTypeLabelAttribute(): string
    {
        return self::TYPE_LABELS[$this->payment_type] ?? $this->payment_type;
    }

    public function getStatusLabelAttribute(): string
    {
        if ($this->payment_type === 'refund') {
            return match ($this->payment_status) {
                'success' => 'Refund selesai',
                'pending' => 'Refund diproses admin',
                default   => self::STATUS_LABELS[$this->payment_status] ?? $this->payment_status,
            };
        }

        return self::STATUS_LABELS[$this->payment_status] ?? $this->payment_status;
    }
}
