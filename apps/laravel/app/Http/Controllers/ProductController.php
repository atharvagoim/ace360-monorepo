<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class ProductController extends Controller
{
    public function index(Request $request)
    {
        $products = Product::query()
            ->when($request->q, fn ($q, $v) => $q->where(fn ($w) => $w
                ->where('name', 'like', "%$v%")->orWhere('sku', 'like', "%$v%")))
            ->when($request->category, fn ($q, $v) => $q->where('category', $v))
            ->when($request->status, fn ($q, $v) => $q->where('status', $v))
            ->orderBy('id')
            ->get();

        return view('products.index', [
            'products' => $products,
            'lowStock' => Product::whereColumn('stock', '<=', 'low_stock_threshold')->where('stock', '>', 0)->orderBy('stock')->get(),
        ]);
    }

    public function store(Request $request)
    {
        $p = Product::create($this->validated($request));

        return redirect()->route('products.index')
            ->with('toast', ["Product '{$p->name}' created successfully", 'Catalog entry added to multi-channel inventory']);
    }

    public function update(Request $request, Product $product)
    {
        $product->update($this->validated($request, $product));

        return redirect()->route('products.index')
            ->with('toast', ["Product '{$product->name}' updated successfully", 'Changes synchronized to multi-channel inventory']);
    }

    public function destroy(Product $product)
    {
        $product->delete();

        return redirect()->route('products.index')
            ->with('toast', ["Product '{$product->name}' deleted", 'Catalog sync to connected stores has been stopped']);
    }

    private function validated(Request $request, ?Product $product = null): array
    {
        return $request->validate([
            'name' => 'required|string|max:255',
            'sku' => ['required', 'string', 'max:64', Rule::unique('products', 'sku')->ignore($product?->id)],
            'category' => 'required|string|max:100',
            'regular_price' => 'required|numeric|min:0',
            'sale_price' => 'nullable|numeric|min:0',
            'stock' => 'required|integer|min:0',
            'low_stock_threshold' => 'required|integer|min:0',
            'status' => 'required|in:active,draft,inactive',
            'description' => 'nullable|string|max:2000',
        ]);
    }
}
