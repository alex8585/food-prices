<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('prices', function (Blueprint $table) {
            $table->unique(
                ['product_id', 'provider_id', 'recorded_on'],
                'prices_product_provider_recorded_on_unique'
            );
        });

        Schema::table('prices', function (Blueprint $table) {
            $table->dropUnique('prices_product_id_recorded_on_unique');
        });
    }

    public function down(): void
    {
        Schema::table('prices', function (Blueprint $table) {
            $table->unique(
                ['product_id', 'recorded_on'],
                'prices_product_id_recorded_on_unique'
            );
        });

        Schema::table('prices', function (Blueprint $table) {
            $table->dropUnique('prices_product_provider_recorded_on_unique');
        });
    }
};
