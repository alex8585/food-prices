<?php

namespace App\Services;

use App\Models\Category;
use App\Models\Product;
use App\Models\Provider;
use Illuminate\Support\Facades\DB;

class PriceImporter
{
    public function __construct(private readonly PriceRecorder $recorder)
    {
    }

    public function import(Provider $provider, Category $category, array $items): array
    {
        $today = now()->toDateString();

        $created = 0;
        $updated = 0;
        $unchanged = 0;

        DB::transaction(function () use (
            $provider,
            $category,
            $items,
            $today,
            &$created,
            &$updated,
            &$unchanged
        ) {
            foreach ($items as $item) {
                Product::updateOrCreate(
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

                $productId = (int) Product::where('provider_id', $provider->id)
                    ->where('external_id', $item['external_id'])
                    ->value('id');

                $result = $this->recorder->record($productId, (int) $provider->id, $today, [
                    'price' => $item['price'],
                    'old_price' => $item['old_price'],
                    'discount_percent' => $item['discount_percent'],
                ]);

                if ($result === 'created') {
                    $created++;
                } elseif ($result === 'updated') {
                    $updated++;
                } else {
                    $unchanged++;
                }
            }
        });

        return [
            'created' => $created,
            'updated' => $updated,
            'unchanged' => $unchanged,
        ];
    }
}
