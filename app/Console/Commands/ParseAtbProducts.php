<?php

namespace App\Console\Commands;

use App\Models\Category;
use App\Models\Product;
use App\Models\Provider;
use App\Services\Parsers\AtbParser;
use App\Services\PriceImporter;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Http;
use Throwable;

class ParseAtbProducts extends Command
{
    protected $signature = 'atb:parse-products';

    protected $description = 'Parse all ATB comparison products';

    public function handle(
        AtbParser $parser,
        PriceImporter $importer
    ): int {
        $provider = Provider::where('slug', 'atb')->first();

        if (! $provider) {
            $this->error('ATB provider not found');

            return self::FAILURE;
        }

        $category = Category::where('slug', 'comparison')->first();

        if (! $category) {
            $this->error("Category 'comparison' not found");

            return self::FAILURE;
        }

        // Get product URLs from the comparison category.
        $products = Product::where('provider_id', $provider->id)
            ->where('category_id', $category->id)
            ->whereNotNull('url')
            ->get(['url', 'name'])
            ->unique('url')
            ->values();

        if ($products->isEmpty()) {
            $this->warn('No ATB products found');

            return self::SUCCESS;
        }

        $this->info("Found {$products->count()} products");
        $this->newLine();

        $stats = [
            'inserted' => 0,
            'updated' => 0,
            'unchanged' => 0,
            'failed' => 0,
        ];

        $bar = $this->output->createProgressBar($products->count());
        $bar->start();

        foreach ($products as $product) {
            try {
                $path = parse_url($product->url, PHP_URL_PATH);
                $slug = basename(rtrim($path ?? '', '/'));

                if (! $slug || $slug === 'product') {
                    $stats['failed']++;
                    $bar->advance();
                    continue;
                }

                $response = Http::withHeaders(config('providers.http.headers'))
                    ->timeout(20)
                    ->retry(3, 1000)
                    ->get("https://www.atbmarket.com/product/{$slug}");

                $response->throw();

                $item = $parser->parseProduct($response->body());

                if ($item === null) {
                    $stats['failed']++;
                    $bar->advance();
                    continue;
                }

                $result = $importer->import(
                    $provider,
                    $category,
                    [$item]
                );

                $stats['inserted'] += $result['created'];
                $stats['updated'] += $result['updated'];
                $stats['unchanged'] += $result['unchanged'];
            } catch (Throwable $e) {
                $stats['failed']++;

                $this->newLine();
                $this->warn("Failed: {$product->name} — {$e->getMessage()}");
            }

            $bar->advance();

            sleep(1);
        }

        $bar->finish();

        $this->newLine(2);

        $total = $stats['inserted'] + $stats['updated'] + $stats['unchanged'];

        $this->components->info('ATB product parsing completed');

        $this->table(
            ['Operation', 'Records'],
            [
                ['INSERT (new prices)', $stats['inserted']],
                ['UPDATE (changed prices)', $stats['updated']],
                ['UNCHANGED (not saved)', $stats['unchanged']],
                ['FAILED', $stats['failed']],
                ['TOTAL imported', $total],
            ]
        );

        return self::SUCCESS;
    }
}
