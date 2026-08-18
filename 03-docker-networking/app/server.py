import os
import socket
from http.server import BaseHTTPRequestHandler, HTTPServer


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        host = os.getenv("DATABASE_HOST", "database")
        try:
            with socket.create_connection((host, 6379), timeout=2):
                message = f"Redis is reachable at {host}:6379\n"
        except OSError as error:
            message = f"Redis is not reachable: {error}\n"
        body = message.encode()
        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)


HTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
