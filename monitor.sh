#!/bin/bash

# Скрипт мониторинга веб-приложения
# Автор: Divolend
# Описание: Проверяет доступность приложения и автоматически перезапускает при сбое

# Конфигурация
APP_URL="http://localhost:8000"          # URL проверяемого приложения
APP_SCRIPT="app.py"                      # Имя скрипта приложения
LOG_FILE="logs/monitor.log"              # Файл логов мониторинга
CHECK_INTERVAL=5                         # Интервал проверки в секундах

# Функция логирования с временной меткой
log_message() {
    local message="$1"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $message" | tee -a "$LOG_FILE"
}

# Функция проверки доступности приложения
check_app() {
    # Отправка HTTP-запроса с таймаутом 5 секунд
    # -s: тихий режим (без прогресс-бара)
    # -o /dev/null: игнорирование тела ответа
    # -w "%{http_code}": вывод только HTTP-кода
    local http_code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$APP_URL")
    
    # Проверка статус-кода (200 = успех)
    if [ "$http_code" -eq 200 ]; then
        return 0  # Приложение доступно
    else
        return 1  # Приложение недоступно
    fi
}

# Функция запуска приложения
start_app() {
    log_message "Запуск приложения..."
    
    # Запуск приложения в фоновом режиме
    python3 "$APP_SCRIPT" &
    
    # Сохранение PID процесса
    echo $! > .app.pid
    
    # Ожидание запуска (3 секунды)
    sleep 3
    
    log_message "Приложение запущено (PID: $(cat .app.pid))"
}

# Функция остановки приложения
stop_app() {
    if [ -f .app.pid ]; then
        local pid=$(cat .app.pid)
        log_message "Остановка приложения (PID: $pid)..."
        
        # Отправка сигнала завершения процессу
        kill "$pid" 2>/dev/null
        
        # Удаление файла с PID
        rm -f .app.pid
        log_message "Приложение остановлено"
    fi
}

# Основной цикл мониторинга
log_message "=== Запуск мониторинга ==="

# Начальный запуск приложения
start_app

# Бесконечный цикл проверки
while true; do
    sleep "$CHECK_INTERVAL"
    
    if check_app; then
        log_message "Статус: OK (HTTP 200)"
    else
        log_message "ОШИБКА: Приложение недоступно!"
        stop_app
        start_app
    fi
done