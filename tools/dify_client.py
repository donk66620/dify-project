"""Dify 控制台 API 客户端示例（不含任何密钥）

用法：
    set DIFY_BASE=http://192.168.88.100
    set DIFY_COOKIE=<浏览器 document.cookie>
    set DIFY_CSRF=<浏览器 cookie 中的 csrf_token>
    python dify_client.py

说明：控制台接口需要登录态 Cookie + X-CSRF-Token，二者可在浏览器开发者工具中获取。
"""
import json
import os
import urllib.request

BASE = os.environ.get("DIFY_BASE", "http://127.0.0.1").rstrip("/")
COOKIE = os.environ.get("DIFY_COOKIE", "")
CSRF = os.environ.get("DIFY_CSRF", "")


def api(method, path, payload=None):
    data = json.dumps(payload).encode() if payload is not None else None
    req = urllib.request.Request(BASE + "/console/api" + path, data=data, method=method)
    req.add_header("Content-Type", "application/json")
    req.add_header("Cookie", COOKIE)
    req.add_header("X-CSRF-Token", CSRF)
    with urllib.request.urlopen(req, timeout=60) as resp:
        return resp.status, resp.read().decode()


def get_draft(app_id):
    return json.loads(api("GET", "/apps/%s/workflows/draft" % app_id)[1])


def save_draft(app_id, graph, features=None):
    body = {"graph": graph, "features": features or {},
            "environment_variables": [], "conversation_variables": []}
    return api("POST", "/apps/%s/workflows/draft" % app_id, body)


def publish(app_id):
    return api("POST", "/apps/%s/workflows/publish" % app_id,
               {"marked_name": "", "marked_comment": ""})


if __name__ == "__main__":
    app_id = os.environ.get("APP_ID", "")
    if not app_id:
        raise SystemExit("请设置 APP_ID 环境变量")
    print(json.dumps(get_draft(app_id)["graph"], ensure_ascii=False)[:300])
