<?php

namespace App\Services\Parsers;

use DOMDocument;
use DOMXPath;

class TavriaParser
{
    private function extractRegularPriceFromScripts(string $html): ?float
    {
        // Next.js хранит данные в экранированном виде: \"price\":44.9
        $clean = str_replace('\\"', '"', $html);

        if (preg_match(
            '/"product":\{"name":"[^"]+","price":(\d+(?:\.\d+)?)/u',
            $clean,
            $m
        )) {
            return (float) $m[1];
        }

        return null;
    }

    public function parseHtml(string $html): ?array
    {
        $xpath = $this->createXPath($html);

        $price = $this->extractPrice($xpath, 'crossed-out-current')
            ?? $this->extractPriceFromJsonLd($html);

        if ($price === null) {
            return null;
        }

        $oldPrice = $this->extractPrice($xpath, 'crossed-out-old')
            ?? $this->extractRegularPriceFromScripts($html);
        // Старая цена имеет смысл только если она выше текущей
        if ($oldPrice !== null && $oldPrice <= $price) {
            $oldPrice = null;
        }
        return [
            'price'            => $price,
            'old_price'        => $oldPrice,
            'discount_percent' => $this->calculateDiscount($price, $oldPrice),
        ];
    }

    private function createXPath(string $html): DOMXPath
    {
        $previous = libxml_use_internal_errors(true);

        $dom = new DOMDocument();
        $dom->loadHTML('<?xml encoding="UTF-8">' . $html);

        libxml_clear_errors();
        libxml_use_internal_errors($previous);

        return new DOMXPath($dom);
    }

    private function extractPrice(DOMXPath $xpath, string $testId): ?float
    {
        $nodes = $xpath->query(
            sprintf('//*[@data-testid="%s"]', $testId)
        );

        if ($nodes === false || $nodes->length === 0) {
            return null;
        }

        return $this->parsePrice($nodes->item(0)->textContent);
    }

    /**
     * "₴44.90", " ₴44.90", "1 234,50 ₴" -> float
     */
    private function parsePrice(string $text): ?float
    {
        // убираем всё, кроме цифр и разделителей (включая nbsp)
        $text = preg_replace('/[^\d,.]/u', '', $text);

        if ($text === '' || $text === null) {
            return null;
        }

        // если есть и запятая, и точка — последний символ является десятичным разделителем
        $lastComma = strrpos($text, ',');
        $lastDot   = strrpos($text, '.');

        if ($lastComma !== false && $lastDot !== false) {
            if ($lastComma > $lastDot) {
                $text = str_replace('.', '', $text);
                $text = str_replace(',', '.', $text);
            } else {
                $text = str_replace(',', '', $text);
            }
        } else {
            $text = str_replace(',', '.', $text);
        }

        return is_numeric($text) ? (float) $text : null;
    }

    private function extractPriceFromJsonLd(string $html): ?float
    {
        if (! preg_match_all(
            '/<script[^>]*type=["\']application\/ld\+json["\'][^>]*>(.*?)<\/script>/si',
            $html,
            $matches
        )) {
            return null;
        }

        foreach ($matches[1] as $json) {
            $data = json_decode(trim($json), true);

            if (! is_array($data)) {
                continue;
            }

            $items = isset($data['@graph']) && is_array($data['@graph'])
                ? $data['@graph']
                : [$data];

            foreach ($items as $item) {
                if (($item['@type'] ?? null) !== 'Product') {
                    continue;
                }

                $offers = $item['offers'] ?? [];

                // offers может быть списком
                if (isset($offers[0]) && is_array($offers[0])) {
                    $offers = $offers[0];
                }

                $value = $offers['priceSpecification']['price']
                    ?? $offers['price']
                    ?? null;

                if (is_numeric($value)) {
                    return (float) $value;
                }
            }
        }

        return null;
    }

    private function calculateDiscount(float $price, ?float $oldPrice): ?int
    {
        if ($oldPrice === null || $oldPrice <= 0 || $oldPrice <= $price) {
            return null;
        }

        return (int) round((($oldPrice - $price) / $oldPrice) * 100);
    }
}
