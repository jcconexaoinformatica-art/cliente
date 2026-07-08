#!/usr/bin/env bash
cd "$(dirname "$0")"
echo "SIGAT ERP - Inicializador Laravel"

if ! command -v php >/dev/null 2>&1; then
  echo "[ERRO] PHP nao encontrado. Instale PHP 8.2+."
  exit 1
fi

if [ ! -d vendor ]; then
  echo "[INFO] Pasta vendor nao encontrada. Rode composer install."
  if command -v composer >/dev/null 2>&1; then
    read -r -p "Deseja executar composer install agora? (s/N): " r
    if [ "$r" = "s" ] || [ "$r" = "S" ]; then composer install; fi
  fi
fi

if [ ! -f .env ] && [ -f .env.example ]; then cp .env.example .env; fi

php artisan key:generate --force >/dev/null 2>&1 || true
php artisan migrate --seed --force

URL="http://127.0.0.1:8000"
if command -v xdg-open >/dev/null 2>&1; then xdg-open "$URL" >/dev/null 2>&1 & fi
php artisan serve --host=127.0.0.1 --port=8000
