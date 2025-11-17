#!/bin/bash

# 现代化博客部署脚本
# Modern Blog Deployment Script

echo "🚀 开始部署你的现代化博客..."
echo "=================================="

# 检查 Git 是否已安装
if ! command -v git &> /dev/null; then
    echo "❌ Git 未安装，请先安装 Git"
    exit 1
fi

# 检查 Git 配置
if [ -z "$(git config --global user.name)" ] || [ -z "$(git config --global user.email)" ]; then
    echo "⚠️  Git 用户信息未配置"
    echo "请先运行以下命令配置 Git："
    echo "git config --global user.name \"你的姓名\""
    echo "git config --global user.email \"你的邮箱\""
    exit 1
fi

echo "✅ Git 环境检查通过"

# 获取用户信息
echo ""
echo "📋 请输入你的博客信息："
echo "=================================="

read -p "你的 GitHub 用户名: " github_username
read -p "你的博客标题: " blog_title
read -p "你的姓名: " author_name
read -p "你的邮箱: " author_email
read -p "博客描述: " blog_description

# 验证输入
if [ -z "$github_username" ] || [ -z "$blog_title" ] || [ -z "$author_name" ] || [ -z "$author_email" ]; then
    echo "❌ 必填信息不能为空"
    exit 1
fi

echo ""
echo "🔧 正在配置博客..."
echo "=================================="

# 备份原始配置文件
cp _config.yml _config.yml.backup

# 生成新的配置文件
cat > _config.yml << EOF
# 现代化博客配置
# Modern Blog Configuration

title: "$blog_title"                    # 博客标题
description: "$blog_description"       # 博客描述
author: "$author_name"                  # 作者名称
email: "$author_email"                  # 联系邮箱
baseurl: ""                             # 子路径（如果有）
url: "https://$github_username.github.io" # GitHub Pages 地址

# 构建设置
markdown: kramdown                       # Markdown 解析器
highlighter: rouge                       # 代码高亮器
permalink: /:categories/:title/         # 文章链接格式

# 分页设置
paginate: 6                             # 每页显示文章数
paginate_path: "/page:num/"             # 分页路径格式

# 插件配置
plugins:
  - jekyll-feed                         # RSS 订阅
  - jekyll-sitemap                      # 站点地图
  - jekyll-paginate                     # 分页功能
  - jekyll-seo-tag                      # SEO 优化

# 集合配置
collections:
  posts:
    output: true
    permalink: /:collection/:name/

# 默认配置
defaults:
  - scope:
      path: ""
      type: "posts"
    values:
      layout: "post"
      author: "$author_name"
  - scope:
      path: ""
    values:
      layout: "default"

# 社交链接配置
social:
  github: "$github_username"             # GitHub 用户名
  twitter: ""                            # Twitter 用户名（可选）
  linkedin: ""                           # LinkedIn 用户名（可选）

# 主题配置 - 现代化配色
theme_color: "#6366f1"                  # 主色调 (靛蓝)
accent_color: "#f59e0b"                  # 强调色 (琥珀)
text_color: "#1f2937"                   # 文字颜色 (深灰)
background_color: "#ffffff"              # 背景颜色 (白色)

# 功能配置
disqus: ""                               # Disqus 评论系统（可选）
google_analytics: ""                     # Google Analytics 4 跟踪 ID（可选）

# 现代化设置
show_excerpts: true                      # 显示文章摘要
show_related: true                       # 显示相关文章
future: false                            # 不发布未来日期的文章

# 时区设置
timezone: Asia/Shanghai                  # 时区设置
EOF

echo "✅ 配置文件已更新"

# 创建 README.md
cat > README.md << EOF
# $blog_title

$blog_description

## 🚀 快速开始

1. 访问: https://$github_username.github.io
2. 开始阅读文章
3. 享受阅读体验！

## 📝 技术栈

- Jekyll - 静态网站生成器
- GitHub Pages - 免费托管
- Modern CSS - 现代化样式

## 📄 许可证

MIT License

## 👤 作者

**$author_name**
- GitHub: [@$github_username](https://github.com/$github_username)
- Email: $author_email
EOF

echo "✅ README.md 已创建"

# 初始化 Git 仓库（如果还没有）
if [ ! -d ".git" ]; then
    echo "🔧 初始化 Git 仓库..."
    git init
fi

# 添加所有文件
echo "📁 添加文件到 Git..."
git add .

# 提交文件
echo "💾 提交更改..."
git commit -m "Initial commit: Add modern Jekyll blog

- 现代化设计风格
- 响应式布局
- SEO 优化
- 社交分享功能
- 评论系统集成

Author: $author_name
Email: $author_email"

echo ""
echo "🎯 下一步操作："
echo "=================================="
echo "1. 访问 https://github.com/new 创建新仓库"
echo "2. 仓库名称: $github_username.github.io"
echo "3. 创建完成后，运行以下命令推送代码："
echo ""
echo "git remote add origin https://github.com/$github_username/$github_username.github.io.git"
echo "git push -u origin main"
echo ""
echo "4. 在仓库设置中启用 GitHub Pages"
echo "5. 访问 https://$github_username.github.io 查看你的博客"
echo ""
echo "📚 详细部署指南请参考: GITHUB_DEPLOY_GUIDE.md"
echo "🚀 祝你部署成功！"