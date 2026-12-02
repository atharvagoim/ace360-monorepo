<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    protected $fillable = [
        'name', 'sku', 'category', 'regular_price', 'sale_price',
        'stock', 'low_stock_threshold', 'status', 'description',
    ];

    protected $casts = [
        'regular_price' => 'decimal:2',
        'sale_price' => 'decimal:2',
    ];

    public function isLow(): bool
    {
        return $this->stock > 0 && $this->stock <= $this->low_stock_threshold;
    }

    /** Bar fill: % of a 200-unit reference capacity (matches design bars). */
    public function stockPercent(): int
    {
        return (int) min(100, round($this->stock / 200 * 100));
    }
}
