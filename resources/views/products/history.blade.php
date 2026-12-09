@extends('layouts.app')

@section('title', 'История цен — ' . $product->name . ' — ' . $provider->name)

@section('content')
    <a class="back" href="{{ route('products.show', $product) }}">← К товару</a>

    <h1>{{ $product->name }}</h1>
    <p class="meta">История цен: {{ $provider->name }}</p>

    @if ($externalUrl)
        <p>
            <a class="button" href="{{ $externalUrl }}" target="_blank" rel="noopener">
                Открыть товар в {{ $provider->name }}
            </a>
        </p>
    @endif

    @include('products._price-history', ['title' => 'Цены по датам', 'prices' => $prices])
@endsection
