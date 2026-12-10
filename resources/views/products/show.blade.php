@extends('layouts.app')

@section('title', $product->name)

@section('content')

    <div class="product">
        @if ($product->image_url)
            <img class="product-image" src="{{ $product->image_url }}" alt="{{ $product->name }}">
        @else
            <div class="product-image thumb-empty">Нет фото</div>
        @endif

        <div class="product-info">
            <h1>{{ $product->name }}</h1>

            <dl>

                <dt>Категория</dt>
                <dd>{{ $product->category?->name ?? '—' }}</dd>

           </dl>

        </div>
    </div>

    <section class="store-cards" aria-label="Цены в магазинах">
        @foreach ($stores as $store)
            @php($latest = $store['latest'])
            <article class="store-card">
                <h2>{{ $store['name'] }}</h2>

                <div class="store-current-price">
                    @if ($latest)
                        {{ $store['display_price'] }} грн{{ $product->unit }}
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
                    История цен ({{ $store['prices_count'] }})
                </a>

                @if ($store['slug'] === 'atb' && $product->url)
                    <a class="button store-external-link" href="{{ $product->url }}" target="_blank" rel="noopener">
                        Показать в магазине
                    </a>
                @elseif ($store['slug'] === 'silpo' && $product->silpo_url)
                    <a class="button store-external-link" href="https://silpo.ua/product/{{ $product->silpo_url }}" target="_blank" rel="noopener">
                        Показать в магазине
                    </a>
                @elseif ($store['slug'] === 'tavriav' && $product->tavriav_url)
                    <a class="button store-external-link" href="https://www.tavriav.ua/p/{{ $product->tavriav_url }}" target="_blank" rel="noopener">
                        Показать в магазине
                    </a>
                @endif
            </article>
        @endforeach
    </section>
@endsection
