<h2>{{ $title }}</h2>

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
