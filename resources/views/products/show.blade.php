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

            <div class="product-buttons">
                @if ($product->url)
                    <a class="button" href="{{ $product->url }}" target="_blank" rel="noopener">
                        Открыть в магазине АТБ
                    </a>
                @endif

                @if ($product->silpo_url)
                    <a class="button" href="https://silpo.ua/product/{{ $product->silpo_url }}" target="_blank" rel="noopener">
                        Открыть в магазине Сильпо
                    </a>
                @endif

                @if ($product->tavriav_url)
                    <a class="button" href="https://www.tavriav.ua/p/{{ $product->tavriav_url }}" target="_blank" rel="noopener">
                        Открыть в магазине Таврия
                    </a>
                @endif
            </div>
        </div>
    </div>

    @include('products._price-history', ['title' => 'История цен АТБ', 'prices' => $prices])

    @if ($silpoPrices->isNotEmpty())
        @include('products._price-history', ['title' => 'История цен Silpo', 'prices' => $silpoPrices])
    @endif

    @if ($tavriaPrices->isNotEmpty())
        @include('products._price-history', ['title' => 'История цен Таврия', 'prices' => $tavriaPrices])
    @endif
@endsection
