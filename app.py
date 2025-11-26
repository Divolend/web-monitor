#!/usr/bin/env python3
# -*- coding: utf-8 -*-

"""
Веб-приложение: Hello World Server

Автор: Divolend
Описание: Простой HTTP-сервер, возвращающий страницу "Hello World" с текущим временем
Порт: 8000 (по умолчанию)
"""

from http.server import HTTPServer, BaseHTTPRequestHandler
import datetime


class HelloHandler(BaseHTTPRequestHandler):
    """Обработчик HTTP-запросов для приложения Hello World"""
    
    def do_GET(self):
        """Обработка GET-запросов и возврат HTML-ответа"""
        self.send_response(200)
        self.send_header('Content-type', 'text/html; charset=utf-8')
        self.end_headers()
        
        # Генерация ответа с текущей меткой времени
        response = """
        <!DOCTYPE html>
        <html>
        <head>
            <title>Hello World</title>
            <meta charset="utf-8">
        </head>
        <body>
            <h1>Hello World!</h1>
            <p>Текущее время: {}</p>
        </body>
        </html>
        """.format(datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S"))
        
        self.wfile.write(response.encode('utf-8'))
    
    def log_message(self, format, *args):
        """Отключение стандартного логирования, т.к. логи обрабатывает скрипт мониторинга"""
        pass


def run_server(port=8000):
    """
    Запуск HTTP-сервера
    
    Параметры:
        port (int): Номер порта для привязки сервера (по умолчанию: 8000)
    """
    server = HTTPServer(('localhost', port), HelloHandler)
    print(f"Сервер запущен на http://localhost:{port}")
    print("Нажмите Ctrl+C для остановки")
    
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nСервер остановлен")
        server.shutdown()


if __name__ == '__main__':
    run_server()