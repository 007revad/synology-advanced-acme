#!/usr/bin/env python3
"""Answers every request with "METHOD|path|X-Key header|body", for e2e.sh.

Usage: echo_server.py <file the port is written to>"""
import http.server
import sys


class Handler(http.server.BaseHTTPRequestHandler):
    def do_POST(self):
        body = self.rfile.read(int(self.headers.get("Content-Length") or 0))
        head = "|".join([self.command, self.path, self.headers.get("X-Key") or "", ""]).encode("latin-1")
        self.send_response(200)
        self.send_header("Content-Length", str(len(head + body)))
        self.end_headers()
        self.wfile.write(head + body)

    do_GET = do_PUT = do_POST

    def log_message(self, *args):
        pass


server = http.server.HTTPServer(("127.0.0.1", 0), Handler)
with open(sys.argv[1], "w") as f:
    f.write(str(server.server_port))
server.serve_forever()
