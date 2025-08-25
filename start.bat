@echo off
chcp 65001 >nul
echo 🚀 启动中国省份地图服务器...
echo 📁 当前目录: %CD%
echo.

REM 检查Python版本
python --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ 使用 Python 启动服务器
    python -m http.server 8000
) else (
    python3 --version >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✅ 使用 Python3 启动服务器
        python3 -m http.server 8000
    ) else (
        echo ❌ 未找到Python，请安装Python后重试
        pause
        exit /b 1
    )
)

echo.
echo 🌐 服务器已启动！
echo 📱 请在浏览器中访问: http://localhost:8000
echo 🛑 按 Ctrl+C 停止服务器
pause
