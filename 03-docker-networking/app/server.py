import os
import socket
from http.server import BaseHTTPRequestHandler, HTTPServer


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path not in ("/", "/health"):
            self.send_error(404)
            return

        host = os.getenv("DATABASE_HOST", "database")
        try:
            with socket.create_connection((host, 6379), timeout=2):
                message = f"Redis is reachable at {host}:6379\n"
                status = 200
        except OSError as error:
            message = f"Redis is not reachable: {error}\n"
            status = 503
        body = message.encode()
        self.send_response(status)
        self.send_header("Content-Type", "text/plain")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, format, *args):
        print(f"{self.client_address[0]} - {format % args}")


if __name__ == "__main__":
    HTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
