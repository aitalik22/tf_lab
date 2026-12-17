import os
import socket
from http.server import HTTPServer, BaseHTTPRequestHandler


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        text = ("Привет из контейнера!\n"
                f"hostname: {socket.gethostname()}\n"
                f"PID: {os.getpid()}\n")
        self.send_response(200)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.end_headers()
        self.wfile.write(text.encode("utf-8"))


print("Сервер запущен на порту 8000", flush=True)
HTTPServer(("0.0.0.0", 8000), Handler).serve_forever()
