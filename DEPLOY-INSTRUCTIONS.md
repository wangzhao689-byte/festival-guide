# 🚀 网站部署指南 - 5 分钟上线

**GitHub 用户名**: wangzhao689-byte  
**网站名称**: festival-guide  
**最终地址**: https://wangzhao689-byte.github.io/festival-guide/

---

## 📋 方法 1：GitHub 网页上传（最简单 ⭐ 推荐）

### 第 1 步：创建仓库

1. 打开 https://github.com/new
2. 填写：
   - **Repository name**: `festival-guide`
   - **Description**: 传统节日指南 - 老黄历
   - 勾选 ✅ **Public**
   - 勾选 ✅ **Add a README file**
3. 点击 **"Create repository"**

---

### 第 2 步：上传网站文件

1. 在仓库页面，点击 **"Add file"** → **"Upload files"**
2. 把以下 5 个文件拖进去：
   - ✅ `index.html`（首页）
   - ✅ `qingming.html`（清明节）
   - ✅ `zhongqiu.html`（中秋节）
   - ✅ `README.md`（说明文档）
   - ✅ `deploy.sh`（部署脚本）
3. 在 **"Commit changes"** 输入框写：`上传网站文件`
4. 点击 **"Commit changes"**

---

### 第 3 步：启用 GitHub Pages

1. 点击仓库顶部的 **"Settings"**（设置）
2. 左侧菜单找到 **"Pages"**
3. 在 **"Build and deployment"** 下：
   - **Source**: Deploy from a branch
   - **Branch**: 选择 `main`
   - **Folder**: 选择 `/ (root)`
4. 点击 **"Save"**

---

### 第 4 步：等待构建（1-2 分钟）

1. 页面会显示 "Your site is live at..."
2. 等待 1-2 分钟
3. 刷新页面，看到绿色勾勾 ✅

---

### 第 5 步：访问网站

打开浏览器访问：
```
https://wangzhao689-byte.github.io/festival-guide/
```

**🎉 恭喜！网站已上线！**

---

## 📋 方法 2：命令行部署（如果你有 GitHub Token）

### 第 1 步：创建 Personal Access Token

1. 打开 https://github.com/settings/tokens
2. 点击 **"Generate new token"** → **"Classic"**
3. 填写：
   - **Note**: `festival-guide deploy`
   - **Expiration**: No expiration
   - **Scopes**: 勾选 `repo` 和 `workflow`
4. 点击 **"Generate token"**
5. **复制 Token**（只显示一次！）

---

### 第 2 步：运行部署命令

```bash
cd /root/.openclaw/workspace/website

# 设置 Git 用户
git config user.email "wangzhao689@github.com"
git config user.name "wangzhao689-byte"

# 重命名分支
git branch -m main

# 提交
git add .
git commit -m "初始化网站"

# 设置远程仓库（替换 YOUR_TOKEN 为你的 token）
git remote add origin https://wangzhao689-byte:YOUR_TOKEN@github.com/wangzhao689-byte/festival-guide.git

# 推送
git push -u origin main
```

---

### 第 3 步：启用 Pages

同方法 1 的第 3 步。

---

## 📱 手机访问

用手机浏览器打开：
```
https://wangzhao689-byte.github.io/festival-guide/
```

---

## ✅ 验证清单

部署完成后检查：

- [ ] 网站能正常访问
- [ ] 首页显示节日列表
- [ ] 点击清明节页面能打开
- [ ] 点击中秋节页面能打开
- [ ] 手机访问正常显示

---

## 🎨 自定义域名（可选）

如果你有自己的域名（如 `junze.com`）：

### 第 1 步：GitHub 设置

1. Settings → Pages
2. Custom domain: `junze.com`
3. Save

### 第 2 步：域名 DNS 设置

在阿里云/腾讯云添加 DNS 记录：

```
类型：CNAME
主机：www
值：wangzhao689-byte.github.io
```

---

## 📝 后续更新

### 添加新节日

1. 复制 `qingming.html` 为 `duanwu.html`
2. 编辑内容
3. 在首页添加链接
4. 提交并推送

### 修改现有内容

1. 直接编辑 HTML 文件
2. 提交更改
3. 网站自动更新（1-2 分钟）

---

## ⚠️ 常见问题

### Q: 网站显示 404

**A**: 等待 1-2 分钟，GitHub 需要时间构建

### Q: 修改后没更新

**A**: 清除浏览器缓存，或按 Ctrl+F5 强制刷新

### Q: 图片不显示

**A**: 检查图片路径，使用相对路径

---

## 🎯 立即开始

**推荐使用方法 1（网页上传）**：

1. 打开 https://github.com/new
2. 创建仓库 `festival-guide`
3. 上传 5 个文件
4. Settings → Pages → 启用
5. 访问网站！

**全程只需 5 分钟！** 🚀

---

_创建日期：2026-03-20 18:45_  
_作者：子铭渊 (Zi Ming Yuan)_
