<?php

namespace App\Services\Parsers;

class SilpoParser
{
    public function parseProduct(array $data): ?array
    {
        $price = $this->toFloat(
            $data['price'] ?? $data['displayPrice'] ?? null
        );

        if ($price === null) {
            return null;
        }

        $oldPrice = $this->toFloat(
            $data['oldPrice'] ?? $data['displayOldPrice'] ?? null
        );

        return [
            'price' => $price,
            'old_price' => $oldPrice,
            'discount_percent' => $this->calculateDiscount(
                $price,
                $oldPrice
            ),
        ];
    }

    private function toFloat(mixed $value): ?float
    {
        if (! is_numeric($value)) {
            return null;
        }

        return (float) $value;
    }

    private function calculateDiscount(
        float $price,
        ?float $oldPrice
    ): ?int {
        if ($oldPrice === null || $oldPrice <= $price || $oldPrice <= 0) {
            return null;
        }

        return (int) round(
            (($oldPrice - $price) / $oldPrice) * 100
        );
    }
}
