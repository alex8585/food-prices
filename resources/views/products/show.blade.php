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

                @if ($stores->first()['latest'])
                    @php($latest = $stores->first()['latest'])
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

    <section class="store-cards" aria-label="Цены в магазинах">
        @foreach ($stores as $store)
            @php($latest = $store['latest'])
            <article class="store-card">
                <h2>{{ $store['name'] }}</h2>

                <div class="store-current-price">
                    @if ($latest)
                        {{ number_format((float) $latest->price, 2, ',', ' ') }} грн{{ $product->unit }}
                    @else
                        <span class="muted">Нет цены</span>
                    @endif
                </div>

                <div class="store-old-price">
                    @if ($latest?->old_price)
                        <span class="old-price">{{ number_format((float) $latest->old_price, 2, ',', ' ') }} грн</span>
                        @if ($latest->discount_percent)
                            <span class="badge">(−{{ $latest->discount_percent }}%)</span>
                        @endif
                    @else
                        <span class="muted">Без скидки</span>
                    @endif
                </div>

                <a class="history-link" href="{{ route('products.history', [$product, $store['slug']]) }}" target="_blank" rel="noopener">
                    История цен <span aria-hidden="true">→</span>
                </a>
            </article>
        @endforeach
    </section>
@endsection
