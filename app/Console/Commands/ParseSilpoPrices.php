<?php

namespace App\Console\Commands;

use App\Models\Price;
use App\Models\Product;
use App\Services\Parsers\SilpoParser;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Http;
use Throwable;

class ParseSilpoPrices extends Command
{
    protected $signature = 'silpo:parse-prices';

    protected $description = 'Parse and save Silpo prices for comparison products';

    protected $base_url = 'https://sf-ecom-api.silpo.ua/v1/uk/branches/00000000-0000-0000-0000-000000000000/products/';

    public function handle(SilpoParser $parser): int
    {
        $providerId = 2;
        $today = now()->toDateString();

        $products = Product::query()
            ->whereNotNull('silpo_url')
            ->where('silpo_url', '!=', '')
            ->orderBy('id')
            ->get();

        $this->info("Found {$products->count()} products with Silpo URLs.");

        $created = 0;
        $updated = 0;
        $skipped = 0;
        $failed = 0;

        foreach ($products as $product) {
            try {
                $url = $this->base_url . ltrim($product->silpo_url, '/');

                $response = Http::withHeaders(
                    config('providers.http.headers', [])
                )
                    ->acceptJson()
                    ->timeout(20)
                    ->retry(2, 1000)
                    ->get($url);

                if (! $response->successful()) {
                    $this->warn(
                        "HTTP {$response->status()}: {$url}"
                    );

                    $failed++;
                    continue;
                }

                $data = $response->json();

                if (! is_array($data)) {
                    $this->warn("Invalid JSON: {$product->name}");
                    $skipped++;
                    continue;
                }

                $item = $parser->parseProduct($data);

                if (! $item || $item['price'] === null) {
                    $this->warn("Price not found: {$product->name}");
                    $skipped++;
                    continue;
                }

                $price = Price::updateOrCreate(
                    [
                        'product_id' => $product->id,
                        'provider_id' => $providerId,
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

                $message = "{$product->name}: {$item['price']} UAH";

                if ($item['discount_percent'] !== null) {
                    $message .= " (-{$item['discount_percent']}%)";
                }

                $this->line($message);
            } catch (Throwable $e) {
                $this->error("{$product->name}: {$e->getMessage()}");
                $failed++;
            }

            usleep(300000);
        }

        $this->newLine();

        $this->info("Created: {$created}");
        $this->info("Updated: {$updated}");
        $this->info("Skipped: {$skipped}");
        $this->info("Failed: {$failed}");

        return self::SUCCESS;
    }
}
