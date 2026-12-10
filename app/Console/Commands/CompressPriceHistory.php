<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;

class CompressPriceHistory extends Command
{
    protected $signature = 'prices:compress-history';

    protected $description = 'Remove consecutive duplicate prices for each product and provider';

    public function handle(): int
    {
        $duplicateIds = [];
        $groups = DB::table('prices')
            ->select('product_id', 'provider_id')
            ->groupBy('product_id', 'provider_id')
            ->orderBy('product_id')
            ->orderBy('provider_id')
            ->get();

        foreach ($groups as $group) {
            $previousPrice = null;

            DB::table('prices')
                ->where('product_id', $group->product_id)
                ->where('provider_id', $group->provider_id)
                ->orderBy('recorded_on')
                ->orderBy('id')
                ->select('id', 'price')
                ->chunk(1000, function ($prices) use (&$previousPrice, &$duplicateIds): void {
                    foreach ($prices as $price) {
                        $currentPrice = (string) $price->price;

                        if ($previousPrice !== null && $currentPrice === $previousPrice) {
                            $duplicateIds[] = $price->id;
                        } else {
                            $previousPrice = $currentPrice;
                        }
                    }
                });
        }

        $this->info('Найдено лишних записей: ' . count($duplicateIds));

        if ($duplicateIds === []) {
            return self::SUCCESS;
        }

        if (!$this->confirm('Удалить эти записи цен?')) {
            $this->comment('Удаление отменено. Данные не изменены.');

            return self::SUCCESS;
        }

        $deleted = 0;

        foreach (array_chunk($duplicateIds, 1000) as $ids) {
            $deleted += DB::table('prices')->whereIn('id', $ids)->delete();
        }

        $this->info("Удалено записей: {$deleted}");

        return self::SUCCESS;
    }
}
