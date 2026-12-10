<?php

namespace App\Http\Controllers;

use App\Models\Product;
use App\Models\Provider;
use App\Models\Price;
use Illuminate\Http\Request;
use Illuminate\View\View;

class ProductController extends Controller
{
    /**
     * Allowed sort keys mapped to the aggregate columns they sort by.
     */

    private const PRICE_PROVIDERS = ['atb', 'silpo', 'tavriav'];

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

        $providers = Provider::query()
            ->whereIn('slug', self::PRICE_PROVIDERS)
            ->get()
            ->keyBy('slug');

        $pricesByProvider = Price::query()
            ->where('product_id', $product->id)
            ->whereIn('provider_id', $providers->pluck('id'))
            ->orderByDesc('recorded_on')
            ->get()
            ->groupBy('provider_id');

        $fallbackNames = [
            'atb' => 'АТБ',
            'silpo' => 'Сільпо',
            'tavriav' => 'Таврия',
        ];

        $stores = collect(self::PRICE_PROVIDERS)->map(function (string $slug) use (
            $fallbackNames,
            $providers,
            $pricesByProvider,
            $product,
        ): array {
            $provider = $providers->get($slug);
            $prices = $provider ? $pricesByProvider->get($provider->id, collect()) : collect();

            return [
                'slug' => $slug,
                'name' => $provider?->name ?? $fallbackNames[$slug],
                'latest' => $prices->first(),
                'prices_count' => $prices->count(),
                'display_price' => $this->formatStorePrice($prices->first(), $slug, $product),
            ];
        });

        return view('products.show', [
            'product' => $product,
            'stores' => $stores,
        ]);
    }

    private function formatStorePrice(?Price $price, string $providerSlug, Product $product): ?string
    {
        if ($price === null) {
            return null;
        }

        $amount = (float) $price->price;

        $productName = mb_strtolower($product->name);

        if ($providerSlug === 'tavriav' && (
            str_contains($productName, 'банан')
            || str_contains($productName, 'крупа 1 кг розумний вибір гречана')
            || str_contains($productName, 'картопля')
        )) {
            $amount *= 10;
        }

        return number_format($amount, 2, ',', ' ');
    }

    public function history(Product $product, string $providerSlug): View
    {
        abort_unless(in_array($providerSlug, self::PRICE_PROVIDERS, true), 404);

        $provider = Provider::query()
            ->where('slug', $providerSlug)
            ->firstOrFail();

        $prices = Price::query()
            ->where('product_id', $product->id)
            ->where('provider_id', $provider->id)
            ->orderByDesc('recorded_on')
            ->get();

        $externalUrl = match ($providerSlug) {
            'atb' => $product->url,
            'silpo' => $product->silpo_url
                ? 'https://silpo.ua/product/' . ltrim($product->silpo_url, '/')
                : null,
            'tavriav' => $product->tavriav_url
                ? 'https://www.tavriav.ua/p/' . ltrim($product->tavriav_url, '/')
                : null,
        };

        return view('products.history', compact('product', 'provider', 'prices', 'externalUrl'));
    }
}
