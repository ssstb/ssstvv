#!/bin/bash
set -e

echo "==> Останавливаем старые контейнеры..."
docker compose down

echo "==> Собираем и запускаем сервисы..."
docker compose up --build -d

echo "==> Ждём готовности сервиса через Nginx (порт 80)..."
for i in {1..10}; do
  if curl -fsS http://localhost:80/ > /dev/null; then
    echo "==> Сервис отвечает (200 OK)!"
    break
  fi
  if [ "$i" -eq 10 ]; then
    echo "Ошибка: сервис не ответил за 10 попыток" >&2
    exit 1
  fi
  sleep 1
done
echo "==> Готово! Сервис доступен на порту 80 (например, http://localhost/docs)" 
