@extends('layouts.app')

@section('title', $product->name)

@section('content')
    <a class="back" href="{{ route('products.index') }}">← Все товары</a>

    <div class="product">
        @if ($product->image_url)
            <img class="product-image" src="{{ $product->image_url }}" alt="{{ $product->name }}">
        @else
            <div class="product-image thumb-empty">Нет фото</div>
        @endif

        <div class="product-info">
            <h1>{{ $product->name }}</h1>

            <dl>
                <dt>Магазин</dt>
                <dd>{{ $product->provider->name }}</dd>

                <dt>Категория</dt>
                <dd>{{ $product->category?->name ?? '—' }}</dd>

                @if ($prices->isNotEmpty())
                    @php($latest = $prices->first())
                    <dt>Текущая цена</dt>
                    <dd class="price">
                        {{ number_format((float) $latest->price, 2, ',', ' ') }} грн{{ $product->unit }}
                    </dd>
                @endif
            </dl>

        </di<div class="product-buttons">
    @if ($product->url)
        <a class="button"
           href="{{ $product->url }}"
           target="_blank"
           rel="noopener">
            Открыть в магазине АТБ
        </a>
    @endif

    @if ($product->silpo_url)
        <a class="button"
           href="https://silpo.ua/product/{{ $product->silpo_url }}"
           target="_blank"
           rel="noopener">
            Открыть в магазине Сильпо
        </a>
    @endif
</div>v>
    </div>

    <h2>История цен АТБ</h2>

    <div class="table-wrap">
        <table>
            <thead>
            <tr>
                <th>Дата</th>
                <th>Цена</th>
                <th>Цена без скидки</th>
                <th>Скидка</th>
            </tr>
            </thead>
            <tbody>
            @forelse ($prices as $price)
                <tr>
                    <td>{{ $price->recorded_on->format('d.m.Y') }}</td>
                    <td class="price">{{ number_format((float) $price->price, 2, ',', ' ') }} грн</td>
                    <td>
                        @if ($price->old_price)
                            <span class="old-price">{{ number_format((float) $price->old_price, 2, ',', ' ') }} грн</span>
                        @else
                            <span class="muted">—</span>
                        @endif
                    </td>
                    <td>
                        @if ($price->discount_percent)
                            <span class="badge">−{{ $price->discount_percent }}%</span>
                        @else
                            <span class="muted">—</span>
                        @endif
                    </td>
                </tr>
            @empty
                <tr>
                    <td colspan="4" class="muted">Цен пока нет.</td>
                </tr>
            @endforelse
            </tbody>
        </table>
    </div>


@if ($product->silpo_url)
    <h2>История цен Silpo</h2>

    <div class="table-wrap">
        <table>
            <thead>
                <tr>
                    <th>Дата</th>
                    <th>Цена</th>
                    <th>Цена без скидки</th>
                    <th>Скидка</th>
                </tr>
            </thead>
            <tbody>
                @forelse ($silpoPrices as $price)
                    <tr>
                        <td>{{ $price->recorded_on->format('d.m.Y') }}</td>
                        <td class="price">
                            {{ number_format((float) $price->price, 2, ',', ' ') }} грн
                        </td>
                        <td>
                            @if ($price->old_price)
                                <span class="old-price">
                                    {{ number_format((float) $price->old_price, 2, ',', ' ') }} грн
                                </span>
                            @else
                                <span class="muted">—</span>
                            @endif
                        </td>
                        <td>
                            @if ($price->discount_percent)
                                <span class="badge">−{{ $price->discount_percent }}%</span>
                            @else
                                <span class="muted">—</span>
                            @endif
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="4" class="muted">Цен пока нет.</td>
                    </tr>
                @endforelse
            </tbody>
        </table>
    </div>
@endif

@endsection
