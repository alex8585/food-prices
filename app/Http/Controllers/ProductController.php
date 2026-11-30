<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\View\View;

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
            // Default: cheapest first
            $sort = 'price';
            $dir  = 'asc';
        }

        $query = Product::query()
            ->with(['category', 'latestPrice'])
            ->withCount('prices')
            ->withAggregate('latestPrice', 'price')
            ->withAggregate('latestPrice', 'discount_percent');

        $column = self::SORTS[$sort];

        // Rows without a value always go last, regardless of direction
        $query->orderByRaw("{$column} IS NULL")->orderBy($column, $dir);

        $products = $query
            ->orderBy('name')
            ->paginate(20)
            ->withQueryString();

        return view('products.index', compact('products', 'sort', 'dir'));
    }

    public function show(Product $product): View
    {
        $product->load([
            'provider',
            'category',
            'prices' => fn($query) => $query->orderByDesc('recorded_on'),
        ]);

        return view('products.show', [
            'product' => $product,
            'prices'  => $product->prices,
        ]);
    }
}
