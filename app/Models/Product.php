<?php

// app/Models/Product.php
namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Product extends Model
{
    protected $fillable = [
        'provider_id',
        'category_id',
        'external_id',
        'name',
        'url',
        'image_url',
        'brand',
        'unit',
        'silpo_url',
        'tavriav_url',
    ];

    public function provider(): BelongsTo
    {
        return $this->belongsTo(Provider::class);
    }

    public function category(): BelongsTo
    {
        return $this->belongsTo(Category::class);
    }

    public function prices(): HasMany
    {
        return $this->hasMany(Price::class)->where('provider_id', 1);
    }

    public function latestPrice(): HasOne
    {
        return $this->hasOne(Price::class)->ofMany(
            ['recorded_on' => 'max', 'id' => 'max'],
            fn($q) => $q->where('provider_id', 1)
        );
    }
}
