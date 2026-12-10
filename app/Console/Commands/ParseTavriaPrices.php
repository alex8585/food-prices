<?php

namespace App\Console\Commands;

use App\Models\Product;
use App\Models\Provider;
use App\Services\Parsers\TavriaParser;
use App\Services\PriceRecorder;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Http;
use Throwable;

class ParseTavriaPrices extends Command
{
    protected $signature = 'tavria:parse-prices';

    protected $description = 'Parse and save Tavria prices for comparison products';

    protected $base_url = 'https://www.tavriav.ua/p/';

    public function handle(TavriaParser $parser, PriceRecorder $recorder): int
    {
        $providerId = Provider::query()
            ->where('slug', 'tavriav')
            ->value('id');

        if ($providerId === null) {
            $this->error('Tavria provider (slug: tavriav) was not found.');

            return self::FAILURE;
        }

        $today = now()->toDateString();

        $products = Product::query()
            ->whereNotNull('tavriav_url')
            ->whereRaw("TRIM(tavriav_url) != ''")
            ->orderBy('id')
            ->get();

        $this->info("Found {$products->count()} products with Tavria slugs.");

        $created = 0;
        $updated = 0;
        $unchanged = 0;
        $skipped = 0;
        $failed = 0;

        foreach ($products as $product) {
            try {
                $url = $this->base_url . trim(trim($product->tavriav_url), "/");

                $response = Http::withHeaders(
                    config('providers.http.headers', [])
                )
                    ->accept('text/html')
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

                $html = $response->body();

                $item = $parser->parseHtml($html);

                if (! $item || $item['price'] === null) {
                    $this->warn("Price not found: {$product->name}");
                    $skipped++;
                    continue;
                }

                $result = $recorder->record($product->id, (int) $providerId, $today, [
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
        $this->info("Unchanged: {$unchanged}");
        $this->info("Skipped: {$skipped}");
        $this->info("Failed: {$failed}");

        return self::SUCCESS;
    }
}
