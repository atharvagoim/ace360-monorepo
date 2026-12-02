<?php

namespace Database\Seeders;

use App\Models\Product;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $rows = [
            ['Classic Cotton T-Shirt', 'APP-TSH-001', 'Apparel', 24.99, 19.99, 142, 20, 'active',
                'Crafted from 100% premium combed organic cotton. Features reinforced double-stitched collar and hems with a tailored modern fit suitable for daily wear.'],
            ['Slim-Fit Denim Jeans', 'APP-JNS-002', 'Apparel', 59.50, null, 85, 20, 'active', 'Stretch denim with a slim, tapered fit.'],
            ['Ergonomic Wireless Mouse', 'ELE-MOU-019', 'Electronics', 39.99, null, 19, 20, 'active', 'Contoured wireless mouse with silent clicks.'],
            ['Matte Ceramic Coffee Mug', 'HOM-MUG-104', 'Home & Living', 14.00, null, 0, 10, 'inactive', 'Hand-glazed matte ceramic mug, 350 ml.'],
            ['Minimalist LED Desk Lamp', 'HOM-LMP-045', 'Home & Living', 48.00, null, 64, 10, 'active', 'Dimmable LED desk lamp with a slim aluminium arm.'],
        ];
        foreach ($rows as [$n, $s, $c, $p, $sp, $st, $lt, $stat, $d]) {
            Product::create([
                'name' => $n, 'sku' => $s, 'category' => $c, 'regular_price' => $p,
                'sale_price' => $sp, 'stock' => $st, 'low_stock_threshold' => $lt,
                'status' => $stat, 'description' => $d,
            ]);
        }
    }
}
