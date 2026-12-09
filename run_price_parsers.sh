#!/usr/bin/env bash

set -Eeuo pipefail
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:${PATH:-}"

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LARADOCK_DIR="${LARADOCK_DIR:-${HOME}/new_data/projects/laradock}"

running_services() {
    (cd "$LARADOCK_DIR" && docker compose ps --services --filter status=running 2>/dev/null)
}

laradock_is_ready() {
    local services
    services="$(running_services)" || return 1

    local service
    for service in nginx mysql phpmyadmin workspace; do
        grep -Fxq "$service" <<< "$services" || return 1
    done
}

if ! laradock_is_ready; then
    echo "[$(date '+%F %T')] Laradock is not running; starting it with larad..."

    # Same command as the `larad` alias, without loading the interactive shell.
    if ! (cd "$LARADOCK_DIR" && docker compose up -d nginx mysql phpmyadmin workspace); then
        echo "[$(date '+%F %T')] Failed to start Laradock." >&2
        exit 1
    fi

    for attempt in {1..60}; do
        if laradock_is_ready; then
            break
        fi

        if (( attempt == 60 )); then
            echo "[$(date '+%F %T')] Laradock workspace/mysql did not become ready in 120 seconds." >&2
            exit 1
        fi

        sleep 2
    done
else
    echo "[$(date '+%F %T')] Laradock is already running."
fi

cd "$PROJECT_DIR"
echo "[$(date '+%F %T')] Starting all price parsers with parse-all..."
# Equivalent to `parse-all` -> `art prices:parse-all`, using the workspace
# container directly so systemd does not need a TTY or an interactive shell.
(cd "$LARADOCK_DIR" && docker compose exec -T -w /var/www/food_prices_app workspace php artisan prices:parse-all)
