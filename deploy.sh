#!/usr/bin/env bash
# Выкатывает свежий main на сервер. Запускается из GitHub Actions по SSH (или руками).
set -euo pipefail
cd "$(dirname "$0")"

git fetch --quiet origin main
git reset --hard --quiet origin/main

echo "deploy $(git rev-parse --short HEAD) · $(TZ=Europe/Moscow date '+%d.%m.%Y %H:%M') МСК" > public/version.txt

docker compose up -d --build --remove-orphans
docker image prune -f >/dev/null
echo "OK: $(cat public/version.txt)"
