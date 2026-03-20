#!/bin/bash
# 传统节日网站 - 一键部署脚本
# 使用方法：bash deploy.sh

echo "============================================================"
echo "🌐 传统节日网站 - 一键部署工具"
echo "============================================================"
echo ""

# 检查是否在正确的目录
if [ ! -f "index.html" ]; then
    echo "❌ 错误：请在 website 目录下运行此脚本"
    echo "   cd /root/.openclaw/workspace/website"
    exit 1
fi

echo "✅ 目录检查通过"
echo ""

# 检查 git 是否安装
if ! command -v git &> /dev/null; then
    echo "❌ 错误：git 未安装"
    echo "   请运行：apt install git 或 yum install git"
    exit 1
fi

echo "✅ Git 已安装"
echo ""

# 输入 GitHub 用户名
read -p "请输入你的 GitHub 用户名：" gh_username

if [ -z "$gh_username" ]; then
    echo "❌ 错误：用户名不能为空"
    exit 1
fi

echo ""
echo "📝 将创建仓库：${gh_username}/festival-guide"
echo ""

read -p "确认继续？(y/n): " confirm

if [ "$confirm" != "y" ]; then
    echo "❌ 已取消"
    exit 0
fi

echo ""
echo "============================================================"
echo "🚀 开始部署..."
echo "============================================================"
echo ""

# 初始化 git（如果还没有）
if [ ! -d ".git" ]; then
    echo "📦 初始化 Git 仓库..."
    git init
    echo "✅ Git 仓库已初始化"
else
    echo "✅ Git 仓库已存在"
fi

echo ""

# 添加所有文件
echo "📦 添加网站文件..."
git add .
echo "✅ 文件已添加"

echo ""

# 提交
echo "📦 提交更改..."
git commit -m "初始化传统节日网站"
echo "✅ 提交完成"

echo ""

# 检查是否已有远程仓库
if git remote | grep -q "^origin$"; then
    echo "⚠️  远程仓库已存在"
    read -p "是否重新配置？(y/n): " reconfig
    
    if [ "$reconfig" = "y" ]; then
        git remote remove origin
        echo "✅ 已删除旧远程仓库"
    else
        echo "⏭️  跳过远程仓库配置"
    fi
fi

# 配置远程仓库
if [ ! -z "$gh_username" ] && ! git remote | grep -q "^origin$"; then
    echo "📦 配置远程仓库..."
    git remote add origin https://github.com/${gh_username}/festival-guide.git
    echo "✅ 远程仓库已配置：https://github.com/${gh_username}/festival-guide.git"
fi

echo ""

# 推送
echo "📦 推送到 GitHub..."
echo "💡 提示：首次推送需要输入 GitHub 用户名和密码（或 Token）"
echo ""

# 尝试推送
git branch -M main 2>/dev/null
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "============================================================"
    echo "✅ 部署成功！"
    echo "============================================================"
    echo ""
    echo "🌐 你的网站地址："
    echo "   https://${gh_username}.github.io/festival-guide/"
    echo ""
    echo "📱 手机访问："
    echo "   用手机浏览器打开上面的链接"
    echo ""
    echo "⏱️  注意："
    echo "   - GitHub 需要 1-2 分钟构建网站"
    echo "   - 如果显示 404，请等待一会儿再刷新"
    echo ""
    echo "📝 后续更新："
    echo "   1. 修改 HTML 文件"
    echo "   2. 运行：git add . && git commit -m \"更新\" && git push"
    echo ""
    echo "============================================================"
else
    echo ""
    echo "❌ 推送失败"
    echo ""
    echo "可能的原因："
    echo "1. GitHub 用户名或密码错误"
    echo "2. 仓库已存在且你没有权限"
    echo "3. 网络连接问题"
    echo ""
    echo "解决方法："
    echo "1. 使用 Personal Access Token 代替密码"
    echo "   https://github.com/settings/tokens"
    echo "2. 检查网络连接"
    echo "3. 手动在 GitHub 创建仓库后重试"
    echo ""
fi
