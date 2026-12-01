<?php

namespace App\Services;

use App\Models\Category;
use App\Models\Price;
use App\Models\Product;
use App\Models\Provider;
use Illuminate\Support\Facades\DB;

class PriceImporter
{
    public function import(Provider $provider, Category $category, array $items): array
    {
        $today = now()->toDateString();

        $created = 0;
        $updated = 0;

        DB::transaction(function () use (
            $provider,
            $category,
            $items,
            $today,
            &$created,
            &$updated
        ) {
            foreach ($items as $item) {
                $product = Product::updateOrCreate(
                    [
                        'provider_id' => $provider->id,
                        'external_id' => $item['external_id'],
                    ],
                    [
                        'category_id' => $category->id,
                        'name' => $item['name'],
                        'url' => $item['url'],
                        'image_url' => $item['image_url'],
                        'brand' => $item['brand'],
                        'unit' => $item['unit'],
                    ]
                );

                $price = Price::updateOrCreate(
                    [
                        'product_id' => $product->id,
                        'provider_id' => $provider->id,
                        'recorded_on' => $today,
                    ],
                    [
                        'price' => $item['price'],
                        'old_price' => $item['old_price'],
                        'discount_percent' => $item['discount_percent'],
                    ]
                );

                if ($price->wasRecentlyCreated) {
                    $created++;
                } else {
                    $updated++;
                }
            }
        });

        return [
            'created' => $created,
            'updated' => $updated,
        ];
    }
}
