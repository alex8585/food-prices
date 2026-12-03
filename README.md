# Food Prices App

A Laravel application that tracks grocery prices over time and compares a small set of key products between two Ukrainian retail chains: **ATB** and **Silpo**.

The main goal is simple: collect ATB prices regularly and watch how they change. Because the chains sell different product lines, the app does **not** try to compare entire catalogs. Instead, you mark roughly 10–20 important ATB products as _comparison items_ (e.g. eggs, milk, bread) and attach a matching Silpo product to each of them. Only those items get a Silpo price.

## Features

- Parses ATB category pages and stores every product with its price history.
- Parses individual ATB products on demand.
- Tracks a curated list of _comparison products_ at both ATB and Silpo.
- Stores one price per product, per provider, per day (re-running a parser on the same day updates the existing record instead of creating duplicates).
- Web UI:
  - **Product list** – photo, name, category, latest price, discount, number of recorded prices; sortable columns.
  - **Product page** – store link, image and the full price history table.

## How It Works

| Concept                 | Description                                                                                                                                                                                                                   |
| ----------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Providers**           | `1 = ATB`, `2 = Silpo` (stored in the `providers` table).                                                                                                                                                                     |
| **Products**            | Every parsed ATB product. A product becomes a _comparison product_ when its `silpo_url` field is filled in.                                                                                                                   |
| **Prices**              | One row per `product_id` + `provider_id` + `recorded_on` date (unique). Both ATB and Silpo prices live in the same table.                                                                                                     |
| **Comparison products** | ATB products with a `silpo_url` (e.g. `https://silpo.ua/product/<slug>-<number>`). Pick a Silpo item with the same quantity/pack size as the ATB item. They don't have to be the identical brand — "eggs" vs. "eggs" is fine. |

## Requirements

- PHP 8.1+ and Composer
- A database supported by Laravel (MySQL / MariaDB / PostgreSQL / SQLite)
- Docker + [Laradock](https://laradock.io/) (recommended; this project is developed inside the Laradock `workspace` container at `/var/www/food_prices_app`)

## Installation

```bash
git clone https://github.com/<your-username>/food_prices_app.git
cd food_prices_app

composer install
cp .env.example .env
php artisan key:generate
```

Configure your database credentials in `.env`, then run the migrations and seeders (the seeders create the providers):

```bash
php artisan migrate --seed
```

### Running inside Laradock

```bash
cd laradock
docker compose exec workspace bash
cd /var/www/food_prices_app

# ...then run any artisan command from this README
```

## Console Commands

The app provides four parsing commands. Together they cover the whole workflow: **catalog → single product → comparison products at ATB → comparison products at Silpo**.

| #   | Command              | Purpose                                                                |
| --- | -------------------- | ---------------------------------------------------------------------- |
| 1   | `prices:parse`       | Parse an entire ATB category and import/update its products and prices |
| 2   | `atb:parse-product`  | Parse and import a single ATB product                                  |
| 3   | `atb:parse-products` | Refresh prices for all ATB comparison products                         |
| 4   | `silpo:parse-prices` | Parse Silpo prices for all comparison products                         |

### 1. `prices:parse` — parse an ATB category

Crawls a whole ATB catalog category, creating new products and recording the current price of every product found.

```bash
php artisan prices:parse atb --category=pecivo-praniki
```

| Argument / option | Description                                                                 |
| ----------------- | --------------------------------------------------------------------------- |
| `provider`        | The provider to parse. Currently `atb`.                                     |
| `--category`      | Category slug as it appears in the ATB catalog URL (e.g. `pecivo-praniki`). |

Use this to discover new products and to build up price history for a whole category.

### 2. `atb:parse-product` — parse a single ATB product

Parses and imports one specific ATB product. Handy when you want to add a product that is not in any parsed category, or to test the parser on a single item.

```bash
php artisan atb:parse-product <product>
```

> Replace `<product>` with the argument your command expects (product URL or slug). Run `php artisan atb:parse-product --help` for the exact signature.

### 3. `atb:parse-products` — parse all ATB comparison products

Iterates over every ATB comparison product and refreshes its ATB price. Run this regularly so that comparison items always have fresh prices on the ATB side.

```bash
php artisan atb:parse-products
```

### 4. `silpo:parse-prices` — parse Silpo prices for comparison products

Goes through every product that has a `silpo_url`, fetches the current Silpo price, and saves it with `provider_id = 2`. The record is written with `updateOrCreate` keyed on `product_id + provider_id + recorded_on`, so running it several times a day will not create duplicates.

```bash
php artisan silpo:parse-prices
```

## Typical Workflow

1. **Discover products** – parse the categories you care about:

    ```bash
    php artisan prices:parse atb --category=pecivo-praniki
    ```

2. **Pick comparison items** – choose ~10–20 important ATB products and set their `silpo_url` to a similar Silpo product (same quantity).
3. **Refresh everything** – run the commands below on a schedule to keep both stores up to date:

    ```bash
    php artisan prices:parse atb --category=pecivo-praniki
    php artisan atb:parse-products
    php artisan silpo:parse-prices
    ```

4. **Watch prices change** in the web UI.

## Running All Commands at Once

The project includes a wrapper command that runs the full update sequence in order:

1. `prices:parse atb --category=pecivo-praniki` — _ATB catalog_
2. `atb:parse-products` — _ATB comparison products_
3. `silpo:parse-prices` — _Silpo prices_

```bash
php artisan <wrapper-command-name>
```

> Replace `<wrapper-command-name>` with the actual signature of the wrapper command.

## Scheduling

To collect prices automatically, schedule the commands in `routes/console.php` (Laravel 11+) or `app/Console/Kernel.php` (older versions):

```php
Schedule::command('prices:parse', ['atb', '--category' => 'pecivo-praniki'])->dailyAt('06:00');
Schedule::command('atb:parse-products')->dailyAt('06:30');
Schedule::command('silpo:parse-prices')->dailyAt('07:00');
```

Make sure the Laravel scheduler is running (a cron entry calling `php artisan schedule:run` every minute).

## Project Structure (relevant parts)

```
app/
├── Console/Commands/     # prices:parse, atb:parse-product, atb:parse-products, silpo:parse-prices
├── Models/               # Product, Price, Provider
└── Services/Parsers/     # ATB and Silpo parsers (e.g. SilpoParser)
```

## Notes & Limitations

- Prices are stored **once per day** per product and provider. Re-running a command on the same day updates that day's record.
- Comparison between chains is intentionally limited to hand-picked items; the product catalogs of ATB and Silpo are not matched automatically.
- Parsers depend on the structure of the retailers' websites/APIs and may need updates if those change.
- Please respect the retailers' terms of service and avoid excessive request rates.

## License

Add your license here (e.g. MIT).
