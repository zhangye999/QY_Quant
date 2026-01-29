param(
    [switch]$NoInstall
)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$backendDir = Join-Path $root "backend"
$frontendDir = Join-Path $root "frontend"

Write-Host "启动 QY_Quant 开发环境..." -ForegroundColor Cyan

if (-not (Test-Path $backendDir)) {
    Write-Error "未找到 backend 目录：$backendDir"
    exit 1
}

if (-not (Test-Path $frontendDir)) {
    Write-Error "未找到 frontend 目录：$frontendDir"
    exit 1
}

# 后端启动命令
if ($NoInstall) {
    $backendCmd = "cd `"$backendDir`"; if (-not (Test-Path .venv)) { python -m venv .venv }; .\.venv\Scripts\python.exe app.py"
} else {
    $backendCmd = "cd `"$backendDir`"; if (-not (Test-Path .venv)) { python -m venv .venv }; .\.venv\Scripts\python.exe -m pip install -r requirements.txt; .\.venv\Scripts\python.exe app.py"
}

# 前端启动命令
if ($NoInstall) {
    $frontendCmd = "cd `"$frontendDir`"; npm run dev"
} else {
    $frontendCmd = "cd `"$frontendDir`"; if (-not (Test-Path node_modules)) { npm install }; npm run dev"
}

Start-Process powershell -ArgumentList "-NoExit", "-Command", $backendCmd
Start-Process powershell -ArgumentList "-NoExit", "-Command", $frontendCmd

Write-Host "已在两个新 PowerShell 窗口中启动后端和前端。" -ForegroundColor Green

