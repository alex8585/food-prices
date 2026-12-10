<?php

namespace App\Console\Commands;

use App\Contracts\ProviderParser;
use App\Models\Category;
use App\Models\Provider;
use App\Services\PriceImporter;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Http;

class ParsePrices extends Command
{
    protected $signature = 'prices:parse
                            {provider=atb : Provider slug}
                            {--category= : Parse only this category slug}
                            {--max-pages=50 : Page limit per category}
                            {--delay=1 : Seconds between requests}';

    protected $description = 'Parse catalog prices of a provider and store them';

    public function handle(PriceImporter $importer): int
    {
        if (! $this->option('category')) {
            $this->error('The --category option is required, e.g. --category=316-kislomolochni-napoi');

            return self::FAILURE;
        }

        $provider = Provider::where('slug', $this->argument('provider'))->firstOrFail();
        $parserClass = config('providers.parsers.' . $provider->slug);

        if (! $parserClass) {
            $this->error("No parser registered for {$provider->slug}");

            return self::FAILURE;
        }

        /** @var ProviderParser $parser */
        $parser = app($parserClass);

        $category = $provider->categories()
            ->where('slug', $this->option('category'))
            ->first();

        if (! $category) {
            $this->error("Category '{$this->option('category')}' not found for {$provider->slug}");

            return self::FAILURE;
        }

        if (! $category->is_active) {
            $this->error("Category '{$category->slug}' is not active, enable it first");

            return self::FAILURE;
        }

        $stats = $this->parseCategory($provider, $category, $parser, $importer);

        $total = $stats['inserted'] + $stats['updated'] + $stats['unchanged'];

        $this->newLine();
        $this->components->info("Price import completed: {$category->slug}");

        $this->table(
            ['Operation', 'Records'],
            [
                ['INSERT (new prices)', $stats['inserted']],
                ['UPDATE (changed prices)', $stats['updated']],
                ['UNCHANGED (not saved)', $stats['unchanged']],
                ['TOTAL', $total],
            ]
        );

        return self::SUCCESS;
    }

    private function parseCategory(
        Provider $provider,
        Category $category,
        ProviderParser $parser,
        PriceImporter $importer
    ): array {
        $seen = [];

        $stats = [
            'inserted' => 0,
            'updated' => 0,
            'unchanged' => 0,
        ];

        for ($page = 1; $page <= (int) $this->option('max-pages'); $page++) {
            $response = Http::withHeaders(config('providers.http.headers'))
                ->timeout(20)
                ->retry(3, 1000)
                ->get($parser->catalogUrl($category->slug), ['page' => $page]);

            if ($response->notFound()) {
                break;
            }

            $response->throw();

            $fresh = array_filter(
                $parser->parsePage($response->body()),
                fn(array $item) => ! isset($seen[$item['external_id']])
            );

            if (! $fresh) {
                break;
            }

            foreach ($fresh as $item) {
                $seen[$item['external_id']] = true;
            }

            $result = $importer->import($provider, $category, $fresh);

            $stats['inserted'] += $result['created'];
            $stats['updated'] += $result['updated'];
            $stats['unchanged'] += $result['unchanged'];

            sleep((int) $this->option('delay'));
        }

        return $stats;
    }
}
