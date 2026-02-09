#!/bin/bash

echo "🌴 海悦轩民宿网站启动中..."
echo ""

# 检查Python是否安装
if command -v python3 &> /dev/null; then
    echo "✓ 使用 Python3 启动服务器"
    python3 -m http.server 8000 &
elif command -v python &> /dev/null; then
    echo "✓ 使用 Python 启动服务器"
    python -m http.server 8000 &
else
    echo "⚠️ 未检测到Python，尝试使用其他方式..."
    
    # 检查Node.js
    if command -v npx &> /dev/null; then
        echo "✓ 使用 npx serve 启动服务器"
        npx serve -p 8000 &
    else
        echo "❌ 请安装Python或Node.js来运行本地服务器"
        echo "或者直接双击 index.html 在浏览器中打开"
        exit 1
    fi
fi

SERVER_PID=$!
echo ""
echo "🚀 服务器已启动！"
echo "🌐 请在浏览器中访问: http://localhost:8000"
echo ""
echo "按 Ctrl+C 停止服务器"
echo ""

# 等待中断信号
trap "kill $SERVER_PID 2>/dev/null; echo ''; echo '🛑 服务器已停止'; exit 0" INT

wait
