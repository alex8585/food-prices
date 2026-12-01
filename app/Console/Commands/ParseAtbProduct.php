<?php

namespace App\Console\Commands;

use App\Models\Category;
use App\Models\Provider;
use App\Services\Parsers\AtbParser;
use App\Services\PriceImporter;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Http;
use Throwable;

class ParseAtbProduct extends Command
{
    protected $signature = 'atb:parse-product
                            {slug : ATB product slug}';

    protected $description = 'Parse and import a single ATB product';

    public function handle(
        AtbParser $parser,
        PriceImporter $importer
    ): int {
        $slug = $this->argument('slug');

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

        $url = "https://www.atbmarket.com/product/{$slug}";

        try {
            $response = Http::withHeaders(config('providers.http.headers'))
                ->timeout(20)
                ->retry(3, 1000)
                ->get($url);

            $response->throw();

            $item = $parser->parseProduct($response->body());

            if ($item === null) {
                $this->error('Product not found or price unavailable');

                return self::FAILURE;
            }


            $result = $importer->import(
                $provider,
                $category,
                [$item]
            );


            $this->info("Product: {$item['name']}");
            $this->info("External ID: {$item['external_id']}");
            $this->info('Price: ' . number_format($item['price'], 2, ',', ' ') . ' UAH');

            $this->info("Created: {$result['created']}");
            $this->info("Updated: {$result['updated']}");

            return self::SUCCESS;
        } catch (Throwable $e) {
            $this->error($e->getMessage());

            return self::FAILURE;
        }
    }
}
