# 🚀 Jekyll 博客 GitHub Pages 部署完整指南

## 📋 部署前准备

### 1. 配置 Git 用户信息

首先，确保你已经配置了 Git 用户信息：

```bash
# 设置你的用户名（替换为你的真实姓名）
git config --global user.name "你的姓名"

# 设置你的邮箱（替换为你的真实邮箱）
git config --global user.email "your-email@example.com"

# 验证配置
git config --list
```

### 2. 检查项目状态

在项目根目录执行：

```bash
# 查看当前状态
git status

# 如果还没有初始化 Git 仓库
git init
```

## 🎯 第一步：创建 GitHub 仓库

### 方法 A：通过 GitHub 网站创建（推荐）

1. **登录 GitHub**
   - 访问 [github.com](https://github.com)
   - 登录你的账号

2. **创建新仓库**
   - 点击右上角的 "+" 按钮
   - 选择 "New repository"

3. **填写仓库信息**
   - **Repository name**: `your-username.github.io`
   - **Description**: "My personal blog"
   - **Public/Private**: 选择 Public
   - ❌ 不要勾选 "Add a README file"
   - ❌ 不要勾选 "Add .gitignore"
   - ❌ 不要勾选 "Add a license"

4. **创建仓库**
   - 点击 "Create repository" 按钮

### 方法 B：通过 GitHub CLI（可选）

如果你安装了 GitHub CLI：

```bash
# 登录 GitHub CLI
gh auth login

# 创建仓库
gh repo create your-username.github.io --public --description "My personal blog"
```

## 📝 第二步：配置项目信息

### 1. 修改 _config.yml

打开 `_config.yml` 文件，确保以下信息正确：

```yaml
# 必须修改的配置
title: "你的博客名称"                    # 例如：小明的技术博客
description: "你的博客描述"              # 例如：分享前端开发经验
author: "你的姓名"                      # 例如：小明
email: "你的邮箱"                      # 例如：xiaoming@example.com
url: "https://your-username.github.io" # 替换为你的 GitHub 用户名

# 社交链接（可选）
social:
  github: "your-github-username"        # 你的 GitHub 用户名
```

### 2. 创建 README.md（可选）

```bash
# 创建项目说明文件
echo "# My Personal Blog

一个基于 Jekyll + GitHub Pages 的现代化个人博客。

## 🚀 快速开始

1. 访问: https://your-username.github.io
2. 开始阅读文章
3. 享受阅读体验！

## 📝 技术栈

- Jekyll - 静态网站生成器
- GitHub Pages - 免费托管
- Modern CSS - 现代化样式

## 📄 许可证

MIT License" > README.md
```

## 🚀 第三步：推送代码到 GitHub

### 1. 添加所有文件

```bash
# 添加所有文件到暂存区
git add .

# 或者添加特定文件
git add _config.yml index.html _layouts/ _posts/ assets/ .github/
```

### 2. 提交代码

```bash
# 提交代码
git commit -m "Initial commit: Add modern Jekyll blog

- 现代化设计风格
- 响应式布局
- SEO 优化
- 社交分享功能
- 评论系统集成"
```

### 3. 连接远程仓库

```bash
# 添加远程仓库（替换 your-username）
git remote add origin https://github.com/your-username/your-username.github.io.git

# 如果远程仓库已存在，先删除再添加
git remote remove origin
git remote add origin https://github.com/your-username/your-username.github.io.git
```

### 4. 推送到 GitHub

```bash
# 推送到 main 分支
git push -u origin main

# 如果你的默认分支是 master
git branch -M master
git push -u origin master
```

## ⚙️ 第四步：启用 GitHub Pages

### 1. 进入仓库设置

- 访问你的 GitHub 仓库页面
- 点击顶部的 "Settings" 选项卡
- 在左侧菜单中找到 "Pages"

### 2. 配置发布源

在 "Source" 部分：
- **Branch**: 选择 `main`（或 `master`）
- **Folder**: 选择 `/(root)`
- 点击 "Save" 按钮

### 3. 等待部署

GitHub 会自动开始部署，通常需要 1-5 分钟。

你可以在仓库的 "Actions" 选项卡中查看部署进度。

## 🎯 第五步：验证部署

### 1. 访问你的博客

部署完成后，访问：
```
https://your-username.github.io
```

### 2. 检查常见问题

如果网站无法访问：

1. **检查仓库名称**
   - 确保仓库名称格式为：`your-username.github.io`
   - 用户名必须与你的 GitHub 用户名完全一致

2. **检查部署状态**
   - 进入仓库的 "Actions" 选项卡
   - 查看最近的部署任务是否成功
   - 如果有错误，查看详细日志

3. **检查配置文件**
   - 确保 `_config.yml` 中的 `url` 设置正确
   - 检查是否有语法错误

4. **强制刷新**
   - 浏览器中按 `Ctrl + F5` 强制刷新
   - 或清除浏览器缓存

## 🔧 第六步：后续更新

### 添加新文章

```bash
# 1. 创建新文章
echo "---
layout: post
title: "我的新文章"
date: $(date +%Y-%m-%d) $(date +%H:%M:%S) +0800
categories: [技术]
tags: [新文章]
---

# 我的新文章

这是文章内容..." > _posts/$(date +%Y-%m-%d)-my-new-post.md

# 2. 提交更改
git add _posts/$(date +%Y-%m-%d)-my-new-post.md
git commit -m "Add new post: 我的新文章"

# 3. 推送到 GitHub
git push origin main
```

### 修改配置

```bash
# 修改配置文件后
git add _config.yml
git commit -m "Update configuration"
git push origin main
```

## 🎨 第七步：个性化定制

### 修改主题颜色

编辑 `assets/css/modern-style.css`：

```css
:root {
  --primary-color: #你的颜色;    /* 修改主色调 */
  --secondary-color: #你的颜色;  /* 修改辅助色 */
}
```

### 添加自定义页面

```bash
# 创建关于页面
echo "---
layout: page
title: 关于我
---

# 关于我

这里是关于页面的内容..." > about.md
```

### 添加头像

1. 准备一张正方形头像图片
2. 放入 `assets/images/avatar.jpg`
3. 在 `_config.yml` 中添加头像配置

## 📊 第八步：添加分析工具

### Google Analytics

1. 注册 [Google Analytics](https://analytics.google.com/)
2. 获取跟踪 ID (格式: G-XXXXXXXXXX)
3. 在 `_config.yml` 中添加：

```yaml
google_analytics: "G-XXXXXXXXXX"
```

### Disqus 评论

1. 注册 [Disqus](https://disqus.com/)
2. 创建站点获取 shortname
3. 在 `_config.yml` 中添加：

```yaml
disqus: "your-disqus-shortname"
```

## 🎉 部署完成！

恭喜！你的现代化博客已经成功部署！

### 后续维护

- 定期更新文章内容
- 监控网站访问情况
- 根据需要调整配置
- 保持主题和插件更新

### 获取更多帮助

- [Jekyll 官方文档](https://jekyllrb.com/docs/)
- [GitHub Pages 文档](https://docs.github.com/en/pages)
- 查看部署日志排查问题

---

**🎉 恭喜！你的现代化博客已经成功部署到 GitHub Pages！**

现在你可以开始分享你的技术见解、生活感悟，与世界分享你的知识和经验了！