#!/usr/bin/env bash
set -euo pipefail

start() {
    docker compose up -d
    docker compose exec app php /var/www/html/artisan config:cache
    docker compose exec app php /var/www/html/artisan route:cache
    docker compose exec app php /var/www/html/artisan view:cache
    echo "Running at http://localhost:8080"
}

stop() {
    docker compose down
    echo "Stopped."
}

case "${1:-}" in
    start)
        start
        ;;
    stop)
        stop
        ;;
    restart)
        stop
        start
        ;;
    status)
        docker compose ps
        ;;
    *)
        echo "Usage: bash run.sh {start|stop|restart|status}"
        exit 1
        ;;
esac
