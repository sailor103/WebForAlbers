#!/bin/bash

echo "🚀 启动中国省份地图服务器..."
echo "📁 当前目录: $(pwd)"
echo ""

# 检查Python版本
if command -v python3 &> /dev/null; then
    echo "✅ 使用 Python 3 启动服务器"
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    echo "✅ 使用 Python 启动服务器"
    python -m SimpleHTTPServer 8000
else
    echo "❌ 未找到Python，请安装Python后重试"
    exit 1
fi

echo ""
echo "🌐 服务器已启动！"
echo "📱 请在浏览器中访问: http://localhost:8000"
echo "🛑 按 Ctrl+C 停止服务器"
