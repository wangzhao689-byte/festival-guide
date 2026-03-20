# 🌐 传统节日网站 - 快速部署指南

**网站类型**: 展示型静态网站  
**托管平台**: GitHub Pages（免费）  
**上线时间**: 5-10 分钟

---

## 📁 网站文件结构

```
website/
├── index.html          # 首页（已完成）
├── qingming.html       # 清明节页面（已完成）
├── zhongqiu.html       # 中秋节页面（已完成）
├── tianshe.html        # 天赦日页面（待创建）
├── jizao.html          # 祭灶节页面（待创建）
└── README.md           # 本文件
```

---

## 🚀 快速上线步骤

### 第 1 步：注册 GitHub 账号（如果没有）

1. 访问 https://github.com
2. 点击 "Sign up" 注册账号
3. 记住你的用户名（如：`junze`）

---

### 第 2 步：创建仓库

**方法 A：使用 GitHub 网页（推荐新手）**

1. 登录 GitHub
2. 点击右上角 "+" → "New repository"
3. 填写：
   - Repository name: `festival-guide`（或你喜欢的名字）
   - 勾选 "Public"
   - 勾选 "Add a README file"
4. 点击 "Create repository"

**方法 B：使用命令行**

```bash
cd /root/.openclaw/workspace/website

# 初始化 git
git init

# 创建仓库（需要 GitHub CLI）
gh repo create festival-guide --public --source=. --remote=origin --push
```

---

### 第 3 步：上传网站文件

**方法 A：使用 GitHub 网页**

1. 进入刚创建的仓库
2. 点击 "Add file" → "Upload files"
3. 把 `website/` 文件夹里的所有 HTML 文件拖进去
4. 在 "Commit changes" 输入框写 "上传网站文件"
5. 点击 "Commit changes"

**方法 B：使用命令行**

```bash
cd /root/.openclaw/workspace/website

# 添加所有文件
git add .

# 提交
git commit -m "上传网站文件"

# 关联远程仓库（替换 YOUR_USERNAME 为你的 GitHub 用户名）
git remote add origin https://github.com/YOUR_USERNAME/festival-guide.git

# 推送
git push -u origin main
```

---

### 第 4 步：启用 GitHub Pages

1. 进入仓库页面
2. 点击 "Settings"（设置）
3. 左侧菜单找到 "Pages"
4. 在 "Source" 下选择：
   - Branch: `main`
   - Folder: `/ (root)`
5. 点击 "Save"
6. 等待 1-2 分钟

---

### 第 5 步：访问你的网站

页面刷新后，你会看到：

```
Your site is live at https://YOUR_USERNAME.github.io/festival-guide/
```

**恭喜！网站已上线！** 🎉

---

## 📱 手机访问

用手机浏览器打开：
```
https://YOUR_USERNAME.github.io/festival-guide/
```

网站已适配手机端！

---

## 🎨 自定义域名（可选）

### 如果你有自己的域名（如 `junze.com`）

1. 在 GitHub Pages 设置页面
2. 找到 "Custom domain"
3. 输入你的域名：`junze.com`
4. 点击 "Save"

### 配置 DNS

在你的域名服务商（阿里云/腾讯云）添加：

```
类型：CNAME
主机：www
值：YOUR_USERNAME.github.io
```

---

## 📝 后续更新网站

### 添加新节日页面

1. 复制 `qingming.html` 为模板
2. 修改内容（节日名称、准备清单等）
3. 在首页添加链接

```bash
# 复制模板
cp qingming.html duanwu.html

# 编辑文件
nano duanwu.html

# 提交更新
git add .
git commit -m "添加端午节页面"
git push
```

### 修改现有内容

1. 直接编辑 HTML 文件
2. 提交并推送

```bash
git add .
git commit -m "更新清明节内容"
git push
```

---

## 🔧 创建更多节日页面

### 天赦日页面模板

```bash
cp qingming.html tianshe.html
# 然后编辑 tianshe.html 的内容
```

### 祭灶节页面模板

```bash
cp qingming.html jizao.html
# 然后编辑 jizao.html 的内容
```

---

## 💡 网站功能扩展

### 添加农历计算

在 `<head>` 部分添加农历库：

```html
<script src="https://cdn.jsdelivr.net/npm/lunar-javascript@1.6.12/lunar.js"></script>
```

### 添加节日倒计时

在首页添加：

```html
<div id="countdown">距离清明节还有 XX 天</div>
```

### 添加搜索功能

使用简单的 JavaScript 搜索：

```javascript
function searchFestival() {
    // 搜索逻辑
}
```

---

## 📊 网站统计（可选）

### 添加 Google Analytics

1. 注册 https://analytics.google.com
2. 获取跟踪代码
3. 添加到每个 HTML 页面的 `<head>` 部分

### 添加百度统计

1. 注册 https://tongji.baidu.com
2. 获取跟踪代码
3. 添加到每个 HTML 页面

---

## ⚠️ 注意事项

1. **文件大小**: GitHub Pages 限制每个仓库 1GB
2. **流量限制**: 每月 100GB（个人使用足够）
3. **构建时间**: 每次推送后 1-2 分钟更新
4. **HTTPS**: 自动启用，无需配置

---

## 🎯 下一步计划

### 第一阶段（今天）
- [x] 创建首页
- [x] 创建清明节页面
- [x] 创建中秋节页面
- [ ] 部署到 GitHub Pages
- [ ] 测试访问

### 第二阶段（本周）
- [ ] 创建天赦日页面
- [ ] 创建祭灶节页面
- [ ] 创建端午节页面
- [ ] 创建春节页面
- [ ] 添加农历计算功能

### 第三阶段（下周）
- [ ] 添加节日倒计时
- [ ] 添加搜索功能
- [ ] 添加打印清单功能
- [ ] 自定义域名（可选）

---

## 📞 遇到问题？

### 常见问题

**Q: 网站显示 404**
A: 等待 1-2 分钟，GitHub 需要时间构建

**Q: 修改后没更新**
A: 清除浏览器缓存，或按 Ctrl+F5 强制刷新

**Q: 图片不显示**
A: 检查图片路径，使用相对路径

**Q: 手机端显示不正常**
A: 网站已适配，检查手机浏览器是否支持

---

## 🎉 完成！

现在你有一个完全免费的传统节日展示网站了！

**网站地址**: `https://YOUR_USERNAME.github.io/festival-guide/`

**随时可以访问和分享！**

---

_创建日期：2026-03-20_  
_作者：子铭渊 (Zi Ming Yuan)_
