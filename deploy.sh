#!/bin/bash

echo "🌴 海悦轩民宿 - GitHub部署脚本"
echo "================================"
echo ""

# 检查是否提供了GitHub用户名
if [ -z "$1" ]; then
    echo "❌ 请提供GitHub用户名"
    echo "用法: ./deploy.sh YOUR_GITHUB_USERNAME"
    echo ""
    echo "例如: ./deploy.sh johndoe"
    exit 1
fi

GITHUB_USERNAME=$1
REPO_NAME="minsu4"

echo "✓ GitHub用户名: $GITHUB_USERNAME"
echo "✓ 仓库名称: $REPO_NAME"
echo ""

# 检查GitHub CLI是否登录
if ! gh auth status &>/dev/null; then
    echo "⚠️  请先登录GitHub CLI"
    echo "运行: gh auth login"
    echo ""
    echo "或者手动部署:"
    echo "1. 访问 https://github.com/new"
    echo "2. 创建仓库: $REPO_NAME"
    echo "3. 运行以下命令:"
    echo "   git remote add origin https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
    echo "   git push -u origin main"
    exit 1
fi

echo "🚀 正在创建GitHub仓库..."

# 创建GitHub仓库
gh repo create "$REPO_NAME" --public --description "三亚海悦轩精品民宿网站 - 热带自然原木风设计" --source=. --remote=origin --push

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 部署成功！"
    echo ""
    echo "🌐 仓库地址: https://github.com/$GITHUB_USERNAME/$REPO_NAME"
    echo "🌐 网站预览: https://$GITHUB_USERNAME.github.io/$REPO_NAME"
    echo ""
    echo "如需启用GitHub Pages:"
    echo "1. 访问 https://github.com/$GITHUB_USERNAME/$REPO_NAME/settings/pages"
    echo "2. Source选择 'Deploy from a branch'"
    echo "3. Branch选择 'main'，文件夹选择 '/ (root)'"
    echo "4. 点击 Save"
else
    echo ""
    echo "❌ 部署失败"
    echo ""
    echo "请尝试手动部署:"
    echo "1. 访问 https://github.com/new"
    echo "2. 创建仓库: $REPO_NAME"
    echo "3. 运行以下命令:"
    echo "   git remote add origin https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
    echo "   git push -u origin main"
fi