#!/usr/bin/env bash
set -euo pipefail

# Запускает beets import через одноразовый контейнер (docker run --rm),
# монтируя те же volume'ы, что использует основной стек.
# Переменные берутся из .env в корне репозитория.

cd "$(dirname "$0")/.."

ep="$(dirname "$0")/.."
f="$ep/.env"
if [[ -f "$f" ]]; then
  set -a
  source "$f"
  set +a
fi

MUSIC_PATH="${MUSIC_PATH:?MUSIC_PATH не задан, проверь .env}"
NAVIDROME_DATA="${NAVIDROME_DATA:?NAVIDROME_DATA не задан, проверь .env}"

docker run --rm -it \
  -v "${MUSIC_PATH}:/music" \
  -v "${NAVIDROME_DATA}/beets:/data" \
  -v "$(pwd)/beets/config.yaml:/config/config.yaml" \
  -e BEETSDIR=/config \
  beetbox/beets:latest \
  import /music
