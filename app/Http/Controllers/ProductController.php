<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\View\View;
use App\Models\Price;

class ProductController extends Controller
{
    /**
     * Allowed sort keys mapped to the aggregate columns they sort by.
     */
    private const SORTS = [
        'price'    => 'latest_price_price',
        'discount' => 'latest_price_discount_percent',
        'prices'   => 'prices_count',
    ];


    public function index(Request $request): View
    {
        $sort = $request->query('sort');

        if (isset(self::SORTS[$sort])) {
            $dir = $request->query('dir') === 'asc' ? 'asc' : 'desc';
        } else {
            $sort = 'price';
            $dir = 'asc';
        }

        // Only allow these two category filters.
        $allowedCategories = ['pecivo-praniki', 'comparison'];

        $categoryFilter = $request->query('category');

        if (! in_array($categoryFilter, $allowedCategories, true)) {
            $categoryFilter = null;
        }

        $query = Product::query()
            ->with(['category', 'latestPrice'])
            ->withCount('prices')
            ->withAggregate('latestPrice', 'price')
            ->withAggregate('latestPrice', 'discount_percent');

        if ($categoryFilter) {
            $query->whereHas('category', function ($q) use ($categoryFilter) {
                $q->where('slug', $categoryFilter);
            });
        }

        $column = self::SORTS[$sort];

        $query->orderByRaw("{$column} IS NULL")
            ->orderBy($column, $dir);

        $products = $query
            ->orderBy('name')
            ->paginate(20)
            ->withQueryString();

        return view('products.index', compact(
            'products',
            'sort',
            'dir',
            'categoryFilter'
        ));
    }


    public function show(Product $product): View
    {
        $product->load([
            'provider',
            'category',
            'prices' => fn($query) => $query
                ->where('provider_id', 1)
                ->orderByDesc('recorded_on'),
        ]);

        $silpoPrices = collect();

        if ($product->silpo_url) {
            $silpoPrices = Price::where('product_id', $product->id)
                ->where('provider_id', 2)
                ->orderByDesc('recorded_on')
                ->get();
        }

        return view('products.show', [
            'product'     => $product,
            'prices'      => $product->prices,
            'silpoPrices' => $silpoPrices,
        ]);
    }
}
