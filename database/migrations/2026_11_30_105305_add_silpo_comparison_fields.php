<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('products', function (Blueprint $table) {
            // Filled only for comparison products: the matching Silpo product id or slug
            $table->string('silpo_id')->nullable()->index();
        });

        Schema::table('prices', function (Blueprint $table) {
            // Existing rows get 1 (ATB) through the default
            $table->foreignId('provider_id')
                ->default(1)
                ->after('product_id')
                ->constrained('providers');
        });
    }

    public function down(): void
    {
        Schema::table('prices', function (Blueprint $table) {
            $table->dropConstrainedForeignId('provider_id');
        });

        Schema::table('products', function (Blueprint $table) {
            $table->dropColumn('silpo_id');
        });
    }
};
