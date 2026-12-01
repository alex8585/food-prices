<?php
// app/Console/Commands/ParseComparisonPrices.php
namespace App\Console\Commands;

use App\Contracts\ProviderParser;
use App\Models\Product;
use App\Models\Provider;
use App\Services\PriceImporter;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Http;
use Throwable;

class ParseComparisonPrices extends Command
{
    protected $signature = 'prices:parse-comparison
                            {--product= : Parse only the product with this id}
                            {--delay=1 : Seconds between requests}';

    protected $description = 'Parse Silpo prices for ATB products that have a silpo_url';

    public function handle(PriceImporter $importer): int
    {
        $provider = Provider::where('slug', 'silpo')->firstOrFail();
        $parserClass = config('providers.parsers.' . $provider->slug);

        if (! $parserClass) {
            $this->error("No parser registered for {$provider->slug}");

            return self::FAILURE;
        }

        /** @var ProviderParser $parser */
        $parser = app($parserClass);

        $products = Product::query()
            ->whereNotNull('silpo_url')
            ->when($this->option('product'), fn($query, $id) => $query->whereKey($id))
            ->orderBy('id')
            ->get();

        if ($products->isEmpty()) {
            $this->warn('No products with silpo_url found');

            return self::SUCCESS;
        }

        $failed = 0;

        foreach ($products as $product) {
            try {
                $response = Http::withHeaders(config('providers.http.headers'))
                    ->timeout(20)
                    ->retry(3, 1000)
                    ->get($parser->productUrl($product->silpo_url));

                $response->throw();

                $item = $parser->parseProduct($response->body());
            } catch (Throwable $e) {
                $this->warn("#{$product->id} {$product->name}: {$e->getMessage()}");
                $failed++;

                continue;
            }

            if ($item === null) {
                $this->warn("#{$product->id} {$product->name}: price not found");
                $failed++;

                continue;
            }

            $importer->storePrice($product, $provider, $item);

            $this->line(sprintf(
                '#%d %s: ATB vs Silpo %s',
                $product->id,
                $product->name,
                number_format($item['price'], 2, ',', ' ')
            ));

            sleep((int) $this->option('delay'));
        }

        $this->info(($products->count() - $failed) . ' of ' . $products->count() . ' parsed');

        return $failed === $products->count() ? self::FAILURE : self::SUCCESS;
    }
}
