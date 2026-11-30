<?php

// database/seeders/ProviderSeeder.php
namespace Database\Seeders;

use App\Models\Provider;
use Illuminate\Database\Seeder;

class ProviderSeeder extends Seeder
{
    public function run(): void
    {
        $atb = Provider::updateOrCreate(
            ['slug' => 'atb'],
            ['name' => 'ATB', 'website' => 'https://www.atbmarket.com']
        );

        $categories = [
            '316-kislomolochni-napoi' => 'Кисломолочні напої',
            'pecivo-praniki' => 'Печиво, пряники',
        ];

        foreach ($categories as $slug => $name) {
            $atb->categories()->updateOrCreate(['slug' => $slug], ['name' => $name]);
        }
    }
}
