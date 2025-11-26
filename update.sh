#!/bin/bash


# Скрипт обновления и перезагрузки мониторинга
# Автор: Divolend
# Описание: Останавливает службу, обновляет файлы и перезапускает


SERVICE_NAME="com.divolend.webmonitor"
PLIST_FILE="$HOME/Library/LaunchAgents/$SERVICE_NAME.plist"

echo "=== Обновление системы мониторинга ==="

# Остановка и выгрузка службы
echo "Остановка службы..."
launchctl stop "$SERVICE_NAME" 2>/dev/null
launchctl unload "$PLIST_FILE" 2>/dev/null

# Копирование обновленного plist файла
echo "Обновление конфигурации..."
cp "$SERVICE_NAME.plist" "$PLIST_FILE"

# Загрузка и запуск службы
echo "Запуск службы..."
launchctl load "$PLIST_FILE"
launchctl start "$SERVICE_NAME"

echo "=== Обновление завершено ==="
echo "Проверка статуса:"
launchctl list | grep webmonitor