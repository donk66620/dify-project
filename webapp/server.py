"""中医药问答前端服务：静态页面 + /api/chat 后端代理（隐藏 API Key，流式转发）"""
import json
import os
import urllib.error
import urllib.request
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
CONF = json.load(open(os.path.join(BASE_DIR, "server_config.json"), encoding="utf-8"))
DIFY_BASE = CONF["dify_base"].rstrip("/")
API_KEY = CONF["api_key"]
PORT = int(CONF.get("port", 8080))


class Handler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=BASE_DIR, **kwargs)

    def log_message(self, fmt, *args):
        print("%s - %s" % (self.address_string(), fmt % args), flush=True)

    def _json(self, code, payload):
        data = json.dumps(payload, ensure_ascii=False).encode("utf-8")
        self.send_response(code)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        if self.path == "/api/health":
            return self._json(200, {"ok": True, "dify": DIFY_BASE})
        return super().do_GET()

    def do_POST(self):
        if self.path != "/api/chat":
            return self._json(404, {"error": "not found"})
        try:
            length = int(self.headers.get("Content-Length") or 0)
            body = self.rfile.read(length)
            req = urllib.request.Request(
                DIFY_BASE + "/v1/chat-messages", data=body, method="POST",
                headers={"Authorization": "Bearer " + API_KEY,
                         "Content-Type": "application/json"})
            resp = urllib.request.urlopen(req, timeout=600)
        except urllib.error.HTTPError as exc:
            return self._json(exc.code, {"error": exc.read().decode("utf-8", "ignore")[:300]})
        except Exception as exc:
            return self._json(502, {"error": "upstream failed: %s" % exc})

        self.send_response(200)
        self.send_header("Content-Type", "text/event-stream; charset=utf-8")
        self.send_header("Cache-Control", "no-cache, no-transform")
        self.send_header("X-Accel-Buffering", "no")
        self.end_headers()
        try:
            while True:
                chunk = resp.read1(2048) if hasattr(resp, "read1") else resp.read(2048)
                if not chunk:
                    break
                self.wfile.write(chunk)
                self.wfile.flush()
        except (BrokenPipeError, ConnectionResetError):
            pass
        finally:
            resp.close()


if __name__ == "__main__":
    server = ThreadingHTTPServer(("0.0.0.0", PORT), Handler)
    print("serving http://0.0.0.0:%d  ->  %s" % (PORT, DIFY_BASE), flush=True)
    server.serve_forever()
