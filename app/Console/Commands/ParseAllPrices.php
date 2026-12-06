<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Artisan;

class ParseAllPrices extends Command
{
    protected $signature = 'prices:parse-all';

    protected $description = 'Run all price parsers sequentially';

    public function handle(): int
    {
        $commands = [
            [
                'name' => 'ATB catalog',
                'command' => 'prices:parse',
                'arguments' => [
                    'provider' => 'atb',
                    '--category' => 'pecivo-praniki',
                ],
            ],
            [
                'name' => 'ATB comparison products',
                'command' => 'atb:parse-products',
                'arguments' => [],
            ],
            [
                'name' => 'Silpo prices',
                'command' => 'silpo:parse-prices',
                'arguments' => [],
            ],
            [
                'name' => 'TavriaV prices',
                'command' => 'tavria:parse-prices',
                'arguments' => [],
            ],
        ];

        $this->components->info('Starting all price parsers');

        foreach ($commands as $index => $task) {
            $this->newLine();

            $this->components->info(
                '[' . ($index + 1) . '/' . count($commands) . '] ' . $task['name']
            );

            $exitCode = Artisan::call(
                $task['command'],
                $task['arguments'],
                $this->output
            );

            if ($exitCode !== self::SUCCESS) {
                $this->newLine();
                $this->components->error(
                    "{$task['name']} failed. Remaining parsers were not started."
                );

                return self::FAILURE;
            }

            $this->components->success("{$task['name']} completed");
        }

        $this->newLine();
        $this->components->info('All price parsers completed successfully');

        return self::SUCCESS;
    }
}
