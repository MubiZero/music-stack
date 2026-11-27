#!/usr/bin/env bash
set -euo pipefail

# Импорт истории прослушиваний из Spotify в ListenBrainz.
# Нужен, чтобы ListenBrainz сразу строил рекомендации (Weekly/Daily Jams)
# на основе уже накопленной истории, а не с нуля.
#
# Шаги:
#
# 1. Запросить экспорт данных в Spotify:
#    Spotify -> Account -> Privacy settings -> Request data export.
#    Запрос обрабатывается до нескольких дней, на почту придёт ссылка
#    на архив с файлами StreamingHistory*.json (или
#    Streaming_History_Audio_*.json в расширенном экспорте).
#
# 2. Распаковать архив и загрузить историю напрямую через веб-форму
#    ListenBrainz (самый простой способ, без доп. инструментов):
#    https://listenbrainz.org/settings/import/
#    Там же можно подключить постоянный импорт из Spotify через OAuth,
#    если не хочется делать выгрузку вручную каждый раз.
#
# 3. Альтернатива через CLI (для разового импорта архива экспорта):
#    python3 -m pip install --user listenbrainz-cli
#    listenbrainz-cli import-spotify-history \
#      --token "$LISTENBRAINZ_TOKEN" \
#      /path/to/StreamingHistory0.json
#
#    Токен для LISTENBRAINZ_TOKEN берётся в профиле:
#    https://listenbrainz.org/settings/
#
# Ниже - заготовка команды для варианта 3, раскомментируй и подставь путь.

# : "${LISTENBRAINZ_TOKEN:?Укажи LISTENBRAINZ_TOKEN в .env}"
# HISTORY_FILE="$1"
# listenbrainz-cli import-spotify-history \
#   --token "$LISTENBRAINZ_TOKEN" \
#   "$HISTORY_FILE"

echo "Это инструкция, а не исполняемый импортёр. Читай комментарии внутри файла." >&2
