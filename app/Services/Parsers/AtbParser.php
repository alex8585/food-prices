<?php
// app/Services/Parsers/AtbParser.php
namespace App\Services\Parsers;

use App\Contracts\ProviderParser;
use Symfony\Component\DomCrawler\Crawler;

class AtbParser implements ProviderParser
{
    private const BASE_URL = 'https://www.atbmarket.com';
    private const SEE_ALL_TEXT = 'Дивитись всі товари';

    public function categoriesUrl(): string
    {
        // The menu is part of the shared layout, so any catalog page contains it
        return self::BASE_URL . '/catalog/pecivo-praniki';
    }

    public function parseCategories(string $html): array
    {
        $crawler = new Crawler($html);
        $names = $this->collectLinkNames($crawler);
        $tree = [];

        $crawler->filter('a[href*="/catalog/"]')->each(
            function (Crawler $link) use (&$tree, $names) {
                if (! $this->isSeeAllLink($link)) {
                    return;
                }

                $parentSlug = $this->slugFromHref($link->attr('href'));

                if ($parentSlug === null || isset($tree[$parentSlug])) {
                    return;
                }

                $list = $link->closest('ul');

                if ($list === null) {
                    return;
                }

                $children = [];

                $list->filter('a[href*="/catalog/"]')->each(
                    function (Crawler $item) use (&$children, $parentSlug, $names) {
                        $slug = $this->slugFromHref($item->attr('href'));

                        if ($slug === null || $slug === $parentSlug || $this->isSeeAllLink($item) || isset($children[$slug])) {
                            return;
                        }

                        $children[$slug] = [
                            'slug' => $slug,
                            'name' => $names[$slug] ?? $this->cleanText($item),
                        ];
                    }
                );

                $tree[$parentSlug] = [
                    'slug' => $parentSlug,
                    'name' => $names[$parentSlug] ?? $parentSlug,
                    'children' => array_values($children),
                ];
            }
        );

        return array_values($tree);
    }

    /** @return array<string, string> slug => first link text found for it */
    private function collectLinkNames(Crawler $crawler): array
    {
        $names = [];

        $crawler->filter('a[href*="/catalog/"]')->each(
            function (Crawler $link) use (&$names) {
                $slug = $this->slugFromHref($link->attr('href'));
                $text = $this->cleanText($link);

                if ($slug !== null && $text !== '' && ! $this->isSeeAllLink($link) && ! isset($names[$slug])) {
                    $names[$slug] = $text;
                }
            }
        );

        return $names;
    }

    private function isSeeAllLink(Crawler $link): bool
    {
        return str_contains($this->cleanText($link), self::SEE_ALL_TEXT);
    }

    private function cleanText(Crawler $node): string
    {
        return trim((string) preg_replace('/\s+/u', ' ', $node->text()));
    }

    private function slugFromHref(?string $href): ?string
    {
        $path = $href ? parse_url($href, PHP_URL_PATH) : null;

        if (! is_string($path) || ! str_starts_with($path, '/catalog/')) {
            return null;
        }

        $slug = trim(substr($path, strlen('/catalog/')), '/');

        return $slug !== '' && ! str_contains($slug, '/') ? $slug : null;
    }

    public function catalogUrl(string $categorySlug): string
    {
        return self::BASE_URL . '/catalog/' . $categorySlug;
    }

    public function parsePage(string $html): array
    {
        $items = (new Crawler($html))
            ->filter('article.catalog-item')
            ->each(fn(Crawler $node) => $this->parseItem($node));

        return array_values(array_filter(
            $items,
            fn(array $item) => $item['external_id'] !== null && $item['price'] !== null
        ));
    }

    /**
     * Parse a single product page (e.g. /product/pecivo-155-g-...).
     * Returns the same item shape as parsePage(), or null if the page has no id or price.
     */
    public function parseProduct(string $html): ?array
    {
        $page = new Crawler($html);
        $cart = $page->filter('.js-product-container .b-addToCart')->first();
        $title = $page->filter('h1.product-page__title')->first();
        $unit = $page->filter('.product-about__price .product-price__unit')->first();

        $item = [
            'external_id' => $this->attr($cart, 'data-itemid'),
            'name' => $title->count() ? trim($title->text()) : null,
            'url' => $this->attr($page->filter('.js-copy-link-item')->first(), 'data-url'),
            'image_url' => $this->attr($page->filter('.cardproduct-tabs__item img')->first(), 'src'),
            'brand' => $this->attr($cart, 'data-brand'),
            'unit' => $unit->count() ? trim($unit->text()) : null,
            ...$this->parseProductPrices($page, $cart),
        ];

        return $item['external_id'] !== null && $item['price'] !== null ? $item : null;
    }

    private function parseItem(Crawler $node): array
    {
        $cart = $node->filter('.b-addToCart');
        $link = $node->filter('.catalog-item__title a');
        $unit = $node->filter('.product-price__unit');
        $href = $this->attr($link, 'href');

        return [
            'external_id' => $this->attr($cart, 'data-itemid'),
            'name' => $link->count() ? trim($link->text()) : null,
            'url' => $href ? self::BASE_URL . $href : null,
            'image_url' => $this->attr($node->filter('img.catalog-item__img'), 'src'),
            'brand' => $this->attr($cart, 'data-brand'),
            'unit' => $unit->count() ? trim($unit->text()) : null,
            ...$this->parsePrices($node, $cart),
        ];
    }

    private function parsePrices(Crawler $node, Crawler $cart): array
    {
        $block = $node->filter('.product-price');
        $values = [];
        $isSale = false;

        if ($block->count()) {
            $values = $block->filter('data[value]')
                ->each(fn(Crawler $data) => (float) $data->attr('value'));
            $isSale = str_contains((string) $block->attr('class'), 'product-price--sale');
        }

        return $this->resolvePrices($values, $isSale, $cart, $node);
    }

    /**
     * On a product page the <data value=""> attributes are empty,
     * so the numbers are read from the visible text of the price spans.
     */
    private function parseProductPrices(Crawler $page, Crawler $cart): array
    {
        $block = $page->filter('.product-about__price')->first();
        $values = [];
        $isSale = false;

        if ($block->count()) {
            $values = array_values(array_filter(
                $block->filter('data > span')->each(fn(Crawler $span) => $this->toFloat($span->text())),
                fn(?float $value) => $value !== null
            ));
            $isSale = str_contains((string) $block->attr('class'), 'product-price--sale');
        }

        return $this->resolvePrices($values, $isSale, $cart, $page);
    }

    private function resolvePrices(array $values, bool $isSale, Crawler $cart, Crawler $scope): array
    {
        $price = null;
        $oldPrice = null;

        if (count($values) >= 2) {
            $price = min($values);
            $oldPrice = max($values);
        } elseif (count($values) === 1) {
            $price = $values[0];
            $discountAmount = (float) $this->attr($cart, 'data-discount');

            if ($isSale && $discountAmount > 0) {
                $oldPrice = round($price + $discountAmount, 2);
            }
        }

        return [
            'price' => $price,
            'old_price' => $oldPrice,
            'discount_percent' => $this->discountPercent($scope, $price, $oldPrice),
        ];
    }

    private function toFloat(string $text): ?float
    {
        $clean = str_replace(',', '.', preg_replace('/[^\d.,]/', '', $text));

        return is_numeric($clean) ? (float) $clean : null;
    }

    private function discountPercent(Crawler $node, ?float $price, ?float $oldPrice): ?int
    {
        $label = $node->filter('.custom-product-label');

        if ($label->count() && preg_match('/(\d+)\s*%/', $label->text(), $matches)) {
            return (int) $matches[1];
        }

        if ($price && $oldPrice && $oldPrice > $price) {
            return (int) round(($oldPrice - $price) / $oldPrice * 100);
        }

        return null;
    }

    private function attr(Crawler $crawler, string $name): ?string
    {
        return $crawler->count() ? $crawler->attr($name) : null;
    }
}
