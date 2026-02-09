# 🚀 手动部署到GitHub指南

由于网络限制，自动部署失败。请按以下步骤手动部署：

## 步骤1：创建GitHub仓库

1. 访问 https://github.com/new
2. 填写信息：
   - **Repository name**: `minsu4` (或 `民宿4`)
   - **Description**: 三亚海悦轩精品民宿网站 - 热带自然原木风设计
   - **Visibility**: Public（推荐）
   - ❌ 不要勾选 "Add a README file"
3. 点击 **Create repository**

## 步骤2：获取GitHub Token

1. 访问 https://github.com/settings/tokens
2. 点击 **Generate new token (classic)**
3. 填写 **Note**: `Deploy Minsu4`
4. 勾选权限：**repo** (完整控制仓库)
5. 点击 **Generate token**
6. **立即复制token**（只显示一次！）

## 步骤3：推送代码

在项目目录中运行：

```bash
cd sanya-homestay

# 如果之前添加过远程仓库，先删除
git remote remove origin 2>/dev/null

# 添加远程仓库
git remote add origin https://github.com/TO3C/minsu4.git

# 推送到GitHub
git branch -M main
git push -u origin main
```

**当提示输入密码时：**
- Username: `TO3C`
- Password: **粘贴刚才生成的GitHub Token**

## 步骤4：验证部署

推送成功后，访问：
https://github.com/TO3C/minsu4

## 启用GitHub Pages（可选）

1. 访问 https://github.com/TO3C/minsu4/settings/pages
2. Source: 选择 **Deploy from a branch**
3. Branch: 选择 **main** / **/(root)**
4. 点击 **Save**
5. 等待2-3分钟，访问在线网站：
   https://TO3C.github.io/minsu4

---

## 📦 项目文件清单

- ✅ index.html - 首页
- ✅ rooms.html - 房间详情页  
- ✅ booking.html - 预定页
- ✅ css/style.css - 主样式
- ✅ css/booking.css - 预定页样式
- ✅ js/main.js - 交互脚本
- ✅ README.md - 项目说明

**本地预览**: `python3 -m http.server 8888`
