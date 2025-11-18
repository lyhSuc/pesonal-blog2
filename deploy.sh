#!/bin/bash

# Jekyll 博客 GitHub 部署脚本
# 自动化部署流程

echo "🚀 开始 Jekyll 博客 GitHub 部署流程..."
echo

# 检查 Git 是否已安装
if ! command -v git &> /dev/null; then
    echo "❌ Git 未安装，请先安装 Git"
    exit 1
fi

# 获取用户信息
echo "📋 请输入以下信息："
echo

read -p "你的 GitHub 用户名: " github_username
read -p "你的姓名 (用于 Git 提交): " user_name
read -p "你的邮箱 (用于 Git 提交): " user_email
read -p "博客标题: " blog_title
read -p "博客描述: " blog_description

# 设置 Git 配置
echo "⚙️  配置 Git..."
git config --global user.name "$user_name"
git config --global user.email "$user_email"

# 更新 _config.yml
echo "📝 更新配置文件..."
sed -i "s/title: \".*\"/title: \"$blog_title\"/" _config.yml
sed -i "s/description: \".*\"/description: \"$blog_description\"/" _config.yml
sed -i "s/author: \".*\"/author: \"$user_name\"/" _config.yml
sed -i "s/email: \".*\"/email: \"$user_email\"/" _config.yml
sed -i "s/github: \".*\"/github: \"$github_username\"/" _config.yml
sed -i "s|url: \".*\"|url: \"https://$github_username.github.io\"|" _config.yml

# 检查 Git 仓库状态
if [ ! -d ".git" ]; then
    echo "📁 初始化 Git 仓库..."
    git init
fi

# 添加文件到暂存区
echo "📦 添加文件到 Git..."
git add .

# 提交代码
echo "💾 提交代码..."
git commit -m "Initial commit: Add modern Jekyll blog

- 现代化设计风格
- 响应式布局
- SEO 优化
- 社交分享功能

Author: $user_name
Email: $user_email"

# 创建远程仓库（使用 GitHub CLI）
echo "🏗️  创建 GitHub 仓库..."
if command -v gh &> /dev/null; then
    gh repo create "$github_username.github.io" --public --description "$blog_description" --source=. --remote=origin --push
else
    echo "ℹ️  GitHub CLI 未安装，请手动创建仓库："
    echo "   1. 访问 https://github.com/new"
    echo "   2. 仓库名称: $github_username.github.io"
    echo "   3. 描述: $blog_description"
    echo "   4. 选择 Public"
    echo "   5. 不要勾选任何初始化选项"
    echo "   6. 创建仓库"
    echo
    echo "然后执行以下命令："
    echo "git remote add origin https://github.com/$github_username/$github_username.github.io.git"
    echo "git branch -M main"
    echo "git push -u origin main"
fi

echo "🎉 部署流程完成！"
echo
echo "下一步："
echo "1. 访问 https://github.com/$github_username/$github_username.github.io/settings/pages"
echo "2. 在 Source 部分选择 'Deploy from a branch'"
echo "3. 选择 main 分支和 /(root) 文件夹"
echo "4. 点击 Save"
echo "5. 等待 1-5 分钟后访问 https://$github_username.github.io"
echo
echo "🌟 你的现代化博客即将上线！"