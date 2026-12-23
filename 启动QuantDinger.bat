@echo off
chcp 65001 >nul
setlocal
title QuantDinger - Local Stack
cd /d "D:\GtHbProj\QuantDinger"

where docker >nul 2>nul
if errorlevel 1 (
  echo [缺少 Docker]
  echo 未检测到 Docker Desktop，QuantDinger 依赖 Docker Compose 运行。
  echo 安装地址：https://www.docker.com/products/docker-desktop/
  start "" "https://www.docker.com/products/docker-desktop/"
  echo 装好并启动 Docker Desktop 后，再次双击本脚本。
  pause
  exit /b 1
)

docker info >nul 2>nul
if errorlevel 1 (
  echo [Docker 引擎未运行]
  echo 请先手动打开 Docker Desktop，等右下角鲸鱼图标变成 Engine running 再双击本脚本。
  pause
  exit /b 1
)

if not exist ".env" (
  echo [初始化] 生成 .env 配置 ...
  py -3 scripts/bootstrap_env.py
  if errorlevel 1 python scripts/bootstrap_env.py
)

echo [启动] docker compose up -d --build ...
docker compose up -d --build
if errorlevel 1 (
  echo 启动失败，查看日志：docker compose logs -f backend
  pause
  exit /b 1
)

echo.
echo 服务状态：
docker compose ps
echo.
echo 前端地址：http://127.0.0.1:8888
echo 后端 API：http://127.0.0.1:5000
start "" "http://127.0.0.1:8888"
echo.
echo 停止服务：docker compose down    （数据卷保留）
echo 查看日志：docker compose logs -f backend
pause
