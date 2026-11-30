<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('title', 'Товары и цены')</title>
    <style>
        :root {
            --bg: #f6f7f9;
            --surface: #ffffff;
            --text: #1d2330;
            --muted: #6b7385;
            --border: #e3e6ec;
            --accent: #2563eb;
            --sale: #dc2626;
        }

        @media (prefers-color-scheme: dark) {
            :root {
                --bg: #12151b;
                --surface: #1a1f28;
                --text: #e6e9ef;
                --muted: #8b93a5;
                --border: #2a303c;
                --accent: #6ea0ff;
                --sale: #ff6b6b;
            }
        }

        * { box-sizing: border-box; }

        body {
            margin: 0;
            padding: 24px 16px;
            background: var(--bg);
            color: var(--text);
            font: 15px/1.45 system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
        }

        main { max-width: 1100px; margin: 0 auto; }
        h1 { margin: 0 0 4px; font-size: 24px; }
        h2 { margin: 28px 0 12px; font-size: 18px; }
        .meta { margin: 0 0 16px; color: var(--muted); }

        .table-wrap {
            overflow-x: auto;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 10px;
        }

        table { width: 100%; border-collapse: collapse; }

        th, td {
            padding: 10px 14px;
            border-bottom: 1px solid var(--border);
            text-align: left;
            vertical-align: middle;
        }

        th { color: var(--muted); font-size: 13px; font-weight: 600; white-space: nowrap; }
        tbody tr:last-child td { border-bottom: 0; }
        tbody tr:hover { background: color-mix(in srgb, var(--accent) 6%, transparent); }

        tr.row-link { cursor: pointer; }

        th a.sort { color: var(--muted); }
        th a.sort:hover { color: var(--text); text-decoration: none; }
        th a.sort.active { color: var(--accent); }
        th.sorted { background: color-mix(in srgb, var(--accent) 12%, transparent); }
        td.col-sorted { background: color-mix(in srgb, var(--accent) 5%, transparent); }
        .sort-arrow { font-size: 11px; margin-left: 2px; opacity: .5; }
        th a.sort.active .sort-arrow { opacity: 1; }

        .num { color: var(--muted); width: 1%; }
        .price { white-space: nowrap; font-weight: 600; }
        .old-price { color: var(--muted); text-decoration: line-through; }

        .thumb {
            display: block;
            width: 56px;
            height: 56px;
            object-fit: contain;
            border-radius: 8px;
            background: #fff;
            border: 1px solid var(--border);
        }

        .thumb-empty {
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--muted);
            background: var(--bg);
        }

        .badge {
            display: inline-block;
            margin-left: 6px;
            padding: 1px 7px;
            border-radius: 999px;
            background: color-mix(in srgb, var(--sale) 15%, transparent);
            color: var(--sale);
            font-size: 13px;
            font-weight: 600;
        }

        .muted { color: var(--muted); }
        a { color: var(--accent); text-decoration: none; }
        a:hover { text-decoration: underline; }

        .back { display: inline-block; margin-bottom: 16px; }

        .product {
            display: flex;
            flex-wrap: wrap;
            gap: 24px;
            padding: 20px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 10px;
        }

        .product-image {
            width: 280px;
            max-width: 100%;
            aspect-ratio: 1;
            object-fit: contain;
            border-radius: 10px;
            background: #fff;
            border: 1px solid var(--border);
        }

        .product-info { flex: 1; min-width: 240px; }
        .product-info dl { margin: 16px 0; display: grid; grid-template-columns: max-content 1fr; gap: 6px 16px; }
        .product-info dt { color: var(--muted); }
        .product-info dd { margin: 0; }

        .button {
            display: inline-block;
            padding: 8px 16px;
            border-radius: 8px;
            background: var(--accent);
            color: #fff;
            font-weight: 600;
        }

        .button:hover { text-decoration: none; opacity: .9; }

        .pagination {
            display: flex;
            flex-wrap: wrap;
            gap: 4px;
            margin: 16px 0 0;
            padding: 0;
            list-style: none;
        }

        .page-link {
            display: block;
            min-width: 36px;
            padding: 6px 10px;
            border: 1px solid var(--border);
            border-radius: 8px;
            background: var(--surface);
            color: var(--text);
            text-align: center;
        }

        a.page-link:hover { border-color: var(--accent); text-decoration: none; }
        .page-item.active .page-link { background: var(--accent); border-color: var(--accent); color: #fff; }
        .page-item.disabled .page-link { color: var(--muted); opacity: .5; }
    </style>
</head>
<body>
<main>
    @yield('content')
</main>
@stack('scripts')
</body>
</html>
