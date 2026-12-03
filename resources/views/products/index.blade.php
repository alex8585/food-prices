@extends('layouts.app')

@section('title', 'Товары и цены')

@section('content')
    <h1>Товары и цены</h1>
    <p class="meta">
        Всего товаров: {{ $products->total() }}
        @if ($products->count())
            · показано {{ $products->firstItem() }}–{{ $products->lastItem() }}
        @endif
    </p>

    <div class="category-filters">
        <a href="{{ request()->fullUrlWithQuery(['category' => 'pecivo-praniki', 'page' => null]) }}"
        class="category-filter {{ $categoryFilter === 'pecivo-praniki' ? 'active' : '' }}">
            Печенье
        </a>

        <a href="{{ request()->fullUrlWithQuery(['category' => 'comparison', 'page' => null]) }}"
        class="category-filter {{ $categoryFilter === 'comparison' ? 'active' : '' }}">
            Сравнительная
        </a>
    </div>



    <div class="table-wrap">
        <table>
            <thead>
            <tr>
                <th>#</th>
                <th>Фото</th>
                <th>Товар</th>
                <th>Категория</th>
                @include('products._sort-th', ['key' => 'price', 'label' => 'Цена'])
                @include('products._sort-th', ['key' => 'discount', 'label' => 'Скидка'])
                @include('products._sort-th', ['key' => 'prices', 'label' => 'Кол-во цен'])
            </tr>
            </thead>
            <tbody>
            @forelse ($products as $product)
                @php($price = $product->latestPrice)
                <tr class="row-link" data-href="{{ route('products.show', $product) }}">
                    <td class="num">{{ $products->firstItem() + $loop->index }}</td>
                    <td>
                        @if ($product->image_url)
                            <img class="thumb" src="{{ $product->image_url }}" alt="{{ $product->name }}" loading="lazy">
                        @else
                            <div class="thumb thumb-empty">—</div>
                        @endif
                    </td>
                    <td>{{ $product->name }}</td>
                    <td class="muted">{{ $product->category?->name ?? '—' }}</td>
                    <td class="price {{ $sort === 'price' ? 'col-sorted' : '' }}">
                        @if ($price)
                            {{ number_format((float) $price->price, 2, ',', ' ') }} грн{{ $product->unit }}
                        @else
                            —
                        @endif
                    </td>
                    <td class="{{ $sort === 'discount' ? 'col-sorted' : '' }}">
                        @if ($price && $price->old_price)
                            <span class="old-price">{{ number_format((float) $price->old_price, 2, ',', ' ') }}</span>
                            @if ($price->discount_percent)
                                <span class="badge">−{{ $price->discount_percent }}%</span>
                            @endif
                        @else
                            <span class="muted">—</span>
                        @endif
                    </td>
                    <td class="muted {{ $sort === 'prices' ? 'col-sorted' : '' }}">{{ $product->prices_count }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="7" class="muted">Товаров пока нет. Запустите prices:parse.</td>
                </tr>
            @endforelse
            </tbody>
        </table>
    </div>

    @if ($products->hasPages())
        {{ $products->links('pagination::bootstrap-4') }}
    @endif
@endsection

@push('scripts')
    <script>
        document.querySelectorAll('tr.row-link').forEach(function (row) {
            row.addEventListener('click', function () {
                window.open(row.dataset.href, '_blank');
            });
        });
    </script>
@endpush
