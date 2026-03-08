#!/bin/sh
set -eu

cd /var/www/html
: "${PORT:=10000}"

if [ "${RUN_MIGRATIONS:-false}" = "true" ]; then
  php artisan migrate --force
fi

exec php artisan serve --host=0.0.0.0 --port="${PORT}"
