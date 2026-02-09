#!/bin/bash

echo "🚀 推送到GitHub脚本"
echo "=================="
echo ""

# 配置
USERNAME="TO3C"
REPO_NAME="minsu4"
REPO_DESC="三亚海悦轩精品民宿网站 - 热带自然原木风设计"

echo "📋 配置信息："
echo "  用户名: $USERNAME"
echo "  仓库名: $REPO_NAME"
echo ""

# 检查gh是否登录
echo "🔍 检查GitHub CLI登录状态..."
if gh auth status &>/dev/null; then
    echo "✅ 已登录GitHub CLI"
    
    echo ""
    echo "📝 步骤1: 创建GitHub仓库..."
    gh repo create "$REPO_NAME" \
        --public \
        --description "$REPO_DESC" \
        --source=. \
        --remote=origin \
        --push
    
    if [ $? -eq 0 ]; then
        echo ""
        echo "✅ 推送成功！"
        echo ""
        echo "🔗 仓库地址: https://github.com/$USERNAME/$REPO_NAME"
        echo "🌐 启用Pages后访问: https://$USERNAME.github.io/$REPO_NAME"
    else
        echo "❌ 推送失败"
    fi
else
    echo "⚠️  未登录GitHub CLI"
    echo ""
    echo "请运行以下命令之一进行部署："
    echo ""
    echo "【方式1】使用GitHub CLI（推荐）："
    echo "  gh auth login"
    echo "  ./push-to-github.sh"
    echo ""
    echo "【方式2】手动推送："
    echo "  1. 访问 https://github.com/new 创建仓库: $REPO_NAME"
    echo "  2. 生成Token: https://github.com/settings/tokens"
    echo "  3. 运行: git push -u origin main"
    echo "     用户名: $USERNAME"
    echo "     密码: 使用生成的Token"
    echo ""
fi
