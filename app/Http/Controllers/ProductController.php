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

    private const ATB = 1;
    private const SILPO = 2;
    private const TAVRIA = 3;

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
        $product->load(['provider', 'category']);

        $pricesByProvider = Price::where('product_id', $product->id)
            ->whereIn('provider_id', [self::ATB, self::SILPO, self::TAVRIA])
            ->orderByDesc('recorded_on')
            ->get()
            ->groupBy('provider_id');

        return view('products.show', [
            'product'      => $product,
            'prices'       => $pricesByProvider->get(self::ATB, collect()),
            'silpoPrices'  => $pricesByProvider->get(self::SILPO, collect()),
            'tavriaPrices' => $pricesByProvider->get(self::TAVRIA, collect()),
        ]);
    }
}
