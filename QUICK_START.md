# 🚀 快速部署指南 - 3分钟上手指南

## 📦 方案：GitHub网页上传（最简单）

### 步骤1：创建仓库（1分钟）

1. 打开浏览器访问 👉 https://github.com/new
2. 填写信息：
   ```
   Repository name: minsu4
   Description: 三亚海悦轩精品民宿网站
   ✓ Public（公开）
   ✗ Add a README file（不要勾选）
   ```
3. 点击绿色按钮 **Create repository**

### 步骤2：上传文件（1分钟）

在新打开的页面中：

1. 找到并点击 **uploading an existing file** 链接
2. 打开文件夹：`/Users/j/Desktop/open/minsu4/sanya-homestay`
3. 选择以下所有文件和文件夹（共10项）：
   - 📄 index.html
   - 📄 rooms.html
   - 📄 booking.html
   - 📄 README.md
   - 📁 css/ (文件夹)
   - 📁 js/ (文件夹)
   - 📁 images/ (文件夹)
   - 📁 .github/ (文件夹)
4. 拖拽到浏览器上传区域，或点击选择文件
5. 等待上传完成
6. 点击 **Commit changes**

### 步骤3：启用网站（1分钟）

1. 点击页面上方的 **Settings** 标签
2. 左侧菜单点击 **Pages**
3. Source 部分：
   - 选择 **Deploy from a branch**
   - Branch 选择 **main** / **/(root)**
4. 点击 **Save**
5. 等待2-3分钟

### ✅ 完成！

- **仓库地址**: https://github.com/TO3C/minsu4
- **网站地址**: https://TO3C.github.io/minsu4

---

## 🔧 备选方案

### 使用压缩包上传

如果你无法直接拖拽文件夹：

1. 在项目目录中创建压缩包：
   ```bash
   cd /Users/j/Desktop/open/minsu4
   zip -r minsu4-deploy.zip sanya-homestay/
   ```

2. 解压后单独上传文件

### 使用 GitHub Desktop

1. 下载：https://desktop.github.com
2. 登录账号 TO3C
3. 选择 "Add existing repository"
4. 选择路径：`/Users/j/Desktop/open/minsu4/sanya-homestay`
5. 点击 "Publish repository"

---

## 📱 验证部署

上传完成后，检查：
- [ ] 访问 https://github.com/TO3C/minsu4 能看到代码
- [ ] 访问 https://TO3C.github.io/minsu4 能看到网站（启用Pages后）

---

## 🆘 常见问题

**Q: 上传后网站显示404？**  
A: 等待2-3分钟，GitHub Pages需要时间部署。

**Q: 样式没有生效？**  
A: 检查文件路径是否正确，确保css文件夹已上传。

**Q: 如何更新网站？**  
A: 重复步骤2，上传修改后的文件即可。

---

**⏱️ 总耗时：约3分钟**  
**🎯 难度：⭐（非常简单）**
