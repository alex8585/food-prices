<?php

// app/Console/Commands/SyncCategories.php
namespace App\Console\Commands;

use App\Contracts\ProviderParser;
use App\Models\Category;
use App\Models\Provider;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Http;

class SyncCategories extends Command
{
    protected $signature = 'categories:sync
                            {provider=atb : Provider slug}
                            {--dry-run : Print the category tree without saving}';

    protected $description = 'Load the category tree of a provider from its site menu';

    public function handle(): int
    {
        $provider = Provider::where('slug', $this->argument('provider'))->firstOrFail();
        $parserClass = config('providers.parsers.' . $provider->slug);

        if (! $parserClass) {
            $this->error("No parser registered for {$provider->slug}");

            return self::FAILURE;
        }

        /** @var ProviderParser $parser */
        $parser = app($parserClass);

        $html = Http::withHeaders(config('providers.http.headers'))
            ->timeout(20)
            ->retry(3, 1000)
            ->get($parser->categoriesUrl())
            ->throw()
            ->body();

        $skip = config('providers.skip_parents.' . $provider->slug, []);

        $tree = array_values(array_filter(
            $parser->parseCategories($html),
            fn(array $parent) => ! in_array($parent['slug'], $skip, true)
        ));

        if (! $tree) {
            $this->error('No categories found, the menu markup may have changed');

            return self::FAILURE;
        }

        $subcategories = array_sum(array_map(fn(array $parent) => count($parent['children']), $tree));
        $this->info(count($tree) . " parents, {$subcategories} subcategories");

        if ($this->option('dry-run')) {
            foreach ($tree as $parent) {
                $this->line("{$parent['name']} ({$parent['slug']})");

                foreach ($parent['children'] as $child) {
                    $this->line("    {$child['name']} ({$child['slug']})");
                }
            }

            return self::SUCCESS;
        }

        DB::transaction(function () use ($provider, $tree) {
            foreach ($tree as $parentData) {
                $parent = Category::firstOrNew([
                    'provider_id' => $provider->id,
                    'slug' => $parentData['slug'],
                ]);

                // Parents are kept only for the tree, their products are in the subcategories
                $parent->fill(['name' => $parentData['name'], 'parent_id' => null]);
                $parent->is_active = false;
                $parent->save();

                foreach ($parentData['children'] as $childData) {
                    // is_active of an existing row is not touched, so manual switching survives a re-sync
                    $child = Category::firstOrNew([
                        'provider_id' => $provider->id,
                        'slug' => $childData['slug'],
                    ]);

                    $child->fill(['name' => $childData['name'], 'parent_id' => $parent->id])->save();
                }
            }
        });

        $this->info('Categories saved');

        return self::SUCCESS;
    }
}
