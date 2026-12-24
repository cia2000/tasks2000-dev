"""Intermediario de prueba local: interrupción de lectura y pérdida de una respuesta."""

import http.client
import json
import socket
import threading
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer


class FaultProxy:
    def __init__(self, api_port):
        state = self
        self.offline = False
        self.drop_next = False
        self.events = []
        self.lock = threading.Lock()

        class Handler(BaseHTTPRequestHandler):
            def log_message(self, format, *args):
                pass

            def do_GET(self):
                if self.path.startswith("/__test/"):
                    with state.lock:
                        action = self.path.removeprefix("/__test/")
                        if action == "offline":
                            state.offline = True
                        elif action == "online":
                            state.offline = False
                        elif action == "drop-next-appointment":
                            state.drop_next = True
                        else:
                            self.send_error(404)
                            return
                        state.events.append({"control": action})
                    self._respond(200, b'{"ok":true}', "application/json")
                else:
                    self._forward()

            def do_POST(self):
                self._forward()

            def _respond(self, status, body, content_type):
                self.send_response(status)
                self.send_header("Content-Type", content_type)
                self.send_header("Content-Length", str(len(body)))
                self.end_headers()
                self.wfile.write(body)

            def _disconnect(self):
                self.close_connection = True
                try:
                    self.connection.shutdown(socket.SHUT_RDWR)
                except OSError:
                    pass
                self.connection.close()

            def _forward(self):
                with state.lock:
                    offline = state.offline
                if offline:
                    with state.lock:
                        state.events.append({"method": self.command, "path": self.path, "event": "offline"})
                    self._disconnect()
                    return
                body = self.rfile.read(int(self.headers.get("Content-Length", "0")))
                connection = http.client.HTTPConnection("127.0.0.1", api_port, timeout=10)
                try:
                    connection.request(self.command, self.path, body=body, headers={
                        "Content-Type": self.headers.get("Content-Type", "application/json"),
                    })
                    response = connection.getresponse()
                    data = response.read()
                    with state.lock:
                        drop = (
                            state.drop_next and self.command == "POST"
                            and self.path == "/api/v1/appointments"
                            and response.status == 201
                        )
                        if drop:
                            state.drop_next = False
                        state.events.append({
                            "method": self.command, "path": self.path,
                            "upstream_status": response.status,
                            "event": "response_dropped" if drop else "forwarded",
                        })
                    if drop:
                        self._disconnect()
                    else:
                        self._respond(response.status, data, response.getheader("Content-Type", "application/json"))
                finally:
                    connection.close()

        self.server = ThreadingHTTPServer(("127.0.0.1", 0), Handler)
        self.thread = threading.Thread(target=self.server.serve_forever, daemon=True)

    @property
    def url(self):
        return f"http://127.0.0.1:{self.server.server_port}"

    def start(self):
        self.thread.start()

    def close(self):
        self.server.shutdown()
        self.thread.join(timeout=10)
        self.server.server_close()

    def save(self, path):
        with self.lock:
            path.write_text(json.dumps(self.events, ensure_ascii=False, indent=2) + "\n")
