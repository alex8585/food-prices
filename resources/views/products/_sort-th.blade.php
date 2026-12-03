@php
    $active = $sort === $key;
    $nextDir = $active && $dir === 'desc' ? 'asc' : 'desc';
@endphp

<th class="{{ $active ? 'sorted' : '' }}">
    <a class="sort {{ $active ? 'active' : '' }}"
       href="{{ request()->fullUrlWithQuery([
           'sort' => $key,
           'dir' => $nextDir,
           'page' => null,
       ]) }}">
        {{ $label }}
        <span class="sort-arrow">{{ $active ? ($dir === 'asc' ? '▲' : '▼') : '⇅' }}</span>
    </a>
</th>
