# GitHub Pages 部署指南

## 🚀 快速开始

本指南将帮助你将 Jekyll 博客部署到 GitHub Pages。

## 📋 前置要求

1. **GitHub 账号** - 如果没有，请访问 [github.com](https://github.com) 注册
2. **Git 基础知识** - 了解基本的 Git 命令
3. **Ruby 环境** - 本地开发时需要（可选）

## 🔧 配置步骤

### 1. 创建 GitHub 仓库

1. 登录 GitHub
2. 点击右上角的 "+" 号，选择 "New repository"
3. 仓库名称格式：
   - 个人站点：`your-username.github.io`
   - 项目站点：任意名称，如 `my-blog`
4. 选择 "Public"（GitHub Pages 免费版只支持公开仓库）
5. 不要初始化 README（因为我们已经有文件了）
6. 点击 "Create repository"

### 2. 本地配置

#### 更新配置文件

编辑 `_config.yml` 文件，更新以下字段：

```yaml
# 替换为你的 GitHub 用户名
url: "https://your-username.github.io"  # 个人站点
# 或者
url: "https://your-username.github.io"  # 项目站点
baseurl: "/my-blog"  # 项目站点需要设置仓库名称

# 更新社交链接
social:
  github: "your-github-username"  # 替换为你的 GitHub 用户名
```

#### 更新 Gemfile

确保使用 `github-pages` gem：

```ruby
gem "github-pages", group: :jekyll_plugins
```

### 3. 推送到 GitHub

```bash
# 初始化 Git 仓库（如果还没有）
git init

# 添加远程仓库
git remote add origin https://github.com/your-username/your-repo-name.git

# 添加所有文件
git add .

# 提交更改
git commit -m "Initial commit: Jekyll blog setup"

# 推送到 GitHub
git push -u origin main
```

### 4. 启用 GitHub Pages

1. 进入你的 GitHub 仓库页面
2. 点击 "Settings" 标签
3. 向下滚动到 "Pages" 部分
4. 在 "Source" 部分：
   - 选择 "Deploy from a branch"
   - 选择 "main" 分支
   - 选择 "/ (root)" 文件夹
5. 点击 "Save"

### 5. 等待部署

- 部署通常需要 1-5 分钟
- 你可以在仓库的 "Actions" 标签页查看部署进度
- 部署完成后，访问你的站点：
  - 个人站点：`https://your-username.github.io`
  - 项目站点：`https://your-username.github.io/my-blog`

## 🔍 验证部署

### 本地测试（推荐）

在推送之前，先在本地测试：

```bash
# 安装依赖
bundle install

# 本地构建
bundle exec jekyll build

# 本地服务（带实时重载）
bundle exec jekyll serve
```

访问 `http://localhost:4000` 查看效果。

### 检查构建状态

1. 在 GitHub 仓库页面，点击 "Actions" 标签
2. 查看最新的工作流运行状态
3. 如果失败，点击查看详细日志

## 🛠️ 常见问题解决

### 构建失败

**问题：** 构建失败，提示插件不支持
**解决：** 确保只使用 GitHub Pages 支持的插件

**问题：** 样式文件未加载
**解决：** 检查 `baseurl` 配置是否正确

**问题：** 页面显示 404
**解决：** 检查文件路径和链接是否正确

### 本地构建问题

**问题：** 依赖安装失败
**解决：**
```bash
# 更新 RubyGems
gem update --system

# 清理缓存
bundle clean --force

# 重新安装
bundle install
```

**问题：** 端口被占用
**解决：**
```bash
# 使用不同端口
bundle exec jekyll serve --port 4001
```

## 📁 文件结构说明

```
├── _config.yml          # Jekyll 配置文件
├── _layouts/            # 页面模板
├── _posts/              # 博客文章
├── _sass/               # Sass 样式文件
├── assets/              # 静态资源
├── .github/workflows/   # GitHub Actions 配置
├── Gemfile             # Ruby 依赖
└── index.html          # 首页
```

## 🎨 自定义主题

### 修改颜色

编辑 `_config.yml`：

```yaml
theme_color: "#6366f1"  # 主色调
accent_color: "#f59e0b"  # 强调色
text_color: "#1f2937"  # 文字颜色
background_color: "#ffffff"  # 背景颜色
```

### 修改布局

编辑 `_layouts/default.html` 和相关的 CSS 文件。

### 添加新文章

在 `_posts/` 目录下创建新的 Markdown 文件，格式：

```markdown
---
layout: post
title: "文章标题"
date: 2024-01-18 10:00:00 +0800
categories: [分类1, 分类2]
tags: [标签1, 标签2]
image: /assets/images/post-image.jpg
---

文章内容...
```

## 🔗 有用链接

- [GitHub Pages 官方文档](https://docs.github.com/en/pages)
- [Jekyll 官方文档](https://jekyllrb.com/docs/)
- [GitHub Pages 支持的插件](https://pages.github.com/versions/)
- [Jekyll 主题展示](http://jekyllthemes.org/)

## 📞 获取帮助

如果遇到问题：

1. 查看 GitHub Actions 的构建日志
2. 检查 Jekyll 官方文档
3. 在 GitHub Discussions 中提问
4. 查看本项目的 Issues

---

🎉 **恭喜！** 你的 Jekyll 博客现在已经成功部署到 GitHub Pages 了！

接下来你可以：
- 自定义主题颜色和样式
- 添加更多博客文章
- 配置评论系统
- 添加 Google Analytics
- 优化 SEO 设置

祝你的博客之旅愉快！🚀