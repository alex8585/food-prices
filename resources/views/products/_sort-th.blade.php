@php
    $active = $sort === $key;
    $nextDir = $active && $dir === 'desc' ? 'asc' : 'desc';
@endphp
<th class="{{ $active ? 'sorted' : '' }}">
    <a class="sort {{ $active ? 'active' : '' }}"
       href="{{ route('products.index', ['sort' => $key, 'dir' => $nextDir]) }}">
        {{ $label }}
        <span class="sort-arrow">{{ $active ? ($dir === 'asc' ? '▲' : '▼') : '⇅' }}</span>
    </a>
</th>
