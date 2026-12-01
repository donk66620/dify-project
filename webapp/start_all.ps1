# 一键启动：80 端口转发 + 前端代理服务 + 公网隧道
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

# 1) 80 -> Dify 虚拟机（若已被占用则跳过）
$busy = Get-NetTCPConnection -LocalPort 80 -State Listen -ErrorAction SilentlyContinue
if (-not $busy) {
  Start-Process -FilePath "python" -ArgumentList "`"$root\tcpproxy.py`"", "80" -WindowStyle Hidden
  Write-Host "[ok] 80 端口转发已启动"
} else {
  Write-Host "[skip] 80 端口已被占用"
}

# 2) 前端 + /api/chat 代理（8080）
$busy8080 = Get-NetTCPConnection -LocalPort 8080 -State Listen -ErrorAction SilentlyContinue
if (-not $busy8080) {
  Start-Process -FilePath "python" -ArgumentList "`"$root\server.py`"" -WindowStyle Hidden -WorkingDirectory $root
  Write-Host "[ok] 前端服务已启动 http://127.0.0.1:8080"
} else {
  Write-Host "[skip] 8080 已占用（可能已在运行）"
}

# 3) 公网隧道
$cf = "C:\Program Files (x86)\cloudflared\cloudflared.exe"
if (Test-Path $cf) {
  Start-Process -FilePath $cf -ArgumentList "tunnel", "--url", "http://127.0.0.1:8080", "--no-autoupdate" `
    -WindowStyle Hidden -RedirectStandardError "$root\tunnel.log"
  Start-Sleep -Seconds 6
  $url = (Select-String -Path "$root\tunnel.log" -Pattern "https://[a-z0-9\-]+\.trycloudflare\.com" -ErrorAction SilentlyContinue |
          Select-Object -Last 1).Matches.Value
  Write-Host "[ok] 公网地址: $url"
} else {
  Write-Host "[warn] 未找到 cloudflared，跳过隧道"
}

Write-Host "`n局域网入口: http://192.168.46.235/"
Write-Host "前端页面:   http://192.168.46.235:8080/index.html"
