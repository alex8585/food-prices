<?php

namespace App\Services;

use App\Models\Price;

class PriceRecorder
{
    /** Returns created, updated, or unchanged. */
    public function record(int $productId, int $providerId, string $recordedOn, array $values): string
    {
        $alreadyRecordedToday = Price::query()
            ->where('product_id', $productId)
            ->where('provider_id', $providerId)
            ->where('recorded_on', $recordedOn)
            ->exists();

        if ($alreadyRecordedToday) {
            return 'unchanged';
        }

        $latest = Price::query()
            ->where('product_id', $productId)
            ->where('provider_id', $providerId)
            ->orderByDesc('recorded_on')
            ->orderByDesc('id')
            ->first();

        if ($latest !== null && (string) $latest->price === number_format((float) $values['price'], 2, '.', '')) {
            return 'unchanged';
        }

        Price::create([
            'product_id' => $productId,
            'provider_id' => $providerId,
            'recorded_on' => $recordedOn,
            ...$values,
        ]);

        return 'created';
    }
}
