<?php
// app/Contracts/ProviderParser.php
namespace App\Contracts;

interface ProviderParser
{
    public function catalogUrl(string $categorySlug): string;

    /** @return array<int, array<string, mixed>> */
    public function parsePage(string $html): array;
    public function categoriesUrl(): string;

    /**
     * @return array<int, array{slug: string, name: string, children: array<int, array{slug: string, name: string}>}>
     */
    public function parseCategories(string $html): array;
}
