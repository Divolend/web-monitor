# Система мониторинга веб-приложения

**Автор:** Divolend  
**Описание:** Автоматический мониторинг веб-приложения с перезапуском при сбоях

## Структура проекта
```
web-monitor/
├── app.py                          # Веб-приложение "Hello World"
├── monitor.sh                      # Скрипт мониторинга
├── update.sh                       # Скрипт обновления службы
├── com.divolend.webmonitor.plist  # Конфигурация LaunchAgent
├── logs/                          # Директория с логами
│   ├── monitor.log                # Логи мониторинга
│   ├── launchd.out.log           # Stdout LaunchAgent
│   └── launchd.err.log           # Stderr LaunchAgent
└── README.md                      # Документация
```

## Компоненты системы

### 1. Веб-приложение (app.py)
- Простой HTTP-сервер на Python
- Порт: 8000
- URL: http://localhost:8000
- Возвращает страницу "Hello World" с текущим временем

### 2. Скрипт мониторинга (monitor.sh)
- Проверяет доступность приложения каждые 5 секунд
- Автоматически перезапускает при недоступности
- Логирует все события в `logs/monitor.log`

### 3. LaunchAgent (com.divolend.webmonitor.plist)
- Автоматический запуск при старте системы
- Поддержка автоматического перезапуска службы
- Перенаправление логов

## Управление службой

### Запуск службы
```bash
launchctl load ~/Library/LaunchAgents/com.divolend.webmonitor.plist
launchctl start com.divolend.webmonitor
```

### Остановка службы
```bash
launchctl stop com.divolend.webmonitor
launchctl unload ~/Library/LaunchAgents/com.divolend.webmonitor.plist
```

### Проверка статуса
```bash
launchctl list | grep webmonitor
```

### Обновление конфигурации
```bash
./update.sh
```

## Просмотр логов

### Логи мониторинга
```bash
tail -f logs/monitor.log
```

### Логи LaunchAgent
```bash
tail -f logs/launchd.out.log
tail -f logs/launchd.err.log
```

## Тестирование

### Проверка доступности приложения
```bash
curl http://localhost:8000
```

### Тест автоматического перезапуска
1. Найти PID процесса: `ps aux | grep app.py`
2. Завершить процесс: `kill [PID]`
3. Проверить логи: мониторинг должен обнаружить сбой и перезапустить приложение

## Конфигурация

### Параметры мониторинга (monitor.sh)
- `APP_URL` - URL проверяемого приложения
- `CHECK_INTERVAL` - интервал проверки в секундах (по умолчанию: 5)
- `LOG_FILE` - путь к файлу логов

### Параметры приложения (app.py)
- `port` - порт веб-сервера (по умолчанию: 8000)

## Технические требования

- macOS 10.10+
- Python 3.x
- curl
- bash

## Удаление системы
```bash
# Остановка и удаление службы
launchctl stop com.divolend.webmonitor
launchctl unload ~/Library/LaunchAgents/com.divolend.webmonitor.plist
rm ~/Library/LaunchAgents/com.divolend.webmonitor.plist

# Удаление файлов проекта
rm -rf ~/web-monitor
```

## Примечания

- Логи ротируются автоматически системой
- Служба запускается автоматически при каждой загрузке системы
- При изменении конфигурации используйте `./update.sh` для применения изменений