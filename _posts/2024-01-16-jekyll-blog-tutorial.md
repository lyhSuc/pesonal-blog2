---
layout: post
title: "Jekyll 博客搭建完全指南"
date: 2024-01-16 14:30:00 +0800
categories: [技术, 教程]
tags: [Jekyll, GitHub Pages, 博客, 静态网站]
image: https://trae-api-sg.mchost.guru/api/ide/v1/text_to_image?prompt=technical%20tutorial%20banner%20with%20Jekyll%20logo%20and%20GitHub%20Pages%20elements%20modern%20gradient%20design&image_size=landscape_16_9
---

# Jekyll 博客搭建完全指南

想拥有一个属于自己的个人博客吗？本教程将手把手教你使用 Jekyll 和 GitHub Pages 搭建一个现代化的个人博客，完全免费且无需购买域名！

## 🎯 为什么选择 Jekyll + GitHub Pages？

### 优势分析
- **完全免费**：不需要购买服务器和域名
- **版本控制**：天然支持 Git 版本管理
- **静态网站**：加载速度快，安全性高
- **自定义程度高**：可以完全控制网站的外观和功能
- **社区活跃**：丰富的主题和插件生态

## 🚀 快速开始

### 1. 环境准备

首先确保你的系统安装了以下工具：

```bash
# 检查 Ruby 版本（需要 2.5.0 或更高）
ruby --version

# 检查 Gem 版本
gem --version

# 检查 Git 版本
git --version
```

### 2. 安装 Jekyll

```bash
# 安装 Jekyll 和 Bundler
gem install jekyll bundler

# 创建新博客
jekyll new my-blog
cd my-blog

# 启动本地服务器
bundle exec jekyll serve
```

访问 `http://localhost:4000` 查看你的博客！

## 📁 项目结构解析

```
my-blog/
├── _config.yml          # 配置文件
├── _posts/              # 博客文章
├── _layouts/            # 页面布局模板
├── _includes/           # 可复用的组件
├── _sass/               # Sass 样式文件
├── assets/              # 静态资源
├── index.html           # 首页
└── Gemfile              # Ruby 依赖管理
```

## 🎨 自定义主题

### 修改配置文件

编辑 `_config.yml` 文件：

```yaml
# Site settings
title: "我的个人博客"
description: "记录技术成长与生活感悟"
author: "你的名字"
email: "your-email@example.com"
baseurl: ""
url: "https://your-username.github.io"

# Build settings
markdown: kramdown
highlighter: rouge
permalink: /:categories/:title/

# Pagination
paginate: 5
paginate_path: "/page:num/"
```

### 创建自定义布局

在 `_layouts` 目录下创建 `default.html`：

```html
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ page.title }} - {{ site.title }}</title>
    <link rel="stylesheet" href="{{ "/assets/css/main.css" | relative_url }}">
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <div class="nav-logo">
                <a href="{{ "/" | relative_url }}">{{ site.title }}</a>
            </div>
            <div class="nav-menu">
                <a href="{{ "/" | relative_url }}">首页</a>
                <a href="{{ "/about/" | relative_url }}">关于</a>
                <a href="{{ "/archive/" | relative_url }}">归档</a>
            </div>
        </div>
    </nav>
    
    <main class="main-content">
        {{ content }}
    </main>
    
    <footer class="footer">
        <p>&copy; {{ 'now' | date: "%Y" }} {{ site.title }}</p>
    </footer>
</body>
</html>
```

## 📝 创建博客文章

在 `_posts` 目录下创建文件，文件名格式为 `YYYY-MM-DD-title.md`：

```markdown
---
layout: post
title: "我的第一篇博客文章"
date: 2024-01-15 10:00:00 +0800
categories: [生活, 技术]
tags: [欢迎, 开始, 博客]
---

# 欢迎来到我的博客

这是我的第一篇博客文章！

## 二级标题

这里是文章内容...

### 三级标题

- 列表项 1
- 列表项 2
- 列表项 3

**加粗文本** 和 *斜体文本*

> 引用内容

```javascript
// 代码块
console.log('Hello, Jekyll!');
```
```

## 🎨 添加酷炫样式

创建 `assets/css/main.scss`：

```scss
---
---

:root {
    --primary-color: #667eea;
    --secondary-color: #764ba2;
    --text-color: #2d3748;
    --background-color: #ffffff;
}

body {
    font-family: 'Inter', sans-serif;
    line-height: 1.6;
    color: var(--text-color);
}

.hero {
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    color: white;
    padding: 4rem 0;
    text-align: center;
}

/* 添加动画效果 */
@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(30px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.post-card {
    animation: fadeInUp 0.6s ease-out;
}
```

## 🚀 部署到 GitHub Pages

### 1. 创建 GitHub 仓库

1. 登录 GitHub
2. 创建新仓库，命名为 `your-username.github.io`
3. 克隆仓库到本地

### 2. 推送代码

```bash
# 初始化 Git 仓库
git init
git add .
git commit -m "Initial commit"

# 添加远程仓库
git remote add origin https://github.com/your-username/your-username.github.io.git

# 推送代码
git push -u origin main
```

### 3. 启用 GitHub Pages

1. 进入仓库设置
2. 找到 "Pages" 选项
3. 选择源分支（通常是 main）
4. 保存设置

几分钟后，访问 `https://your-username.github.io` 查看你的博客！

## 🔧 高级配置

### 添加评论系统

使用 Disqus：

```yaml
# _config.yml
disqus: "your-disqus-shortname"
```

### 添加 Google Analytics

```yaml
# _config.yml
google_analytics: "UA-XXXXXXXX-X"
```

### 创建自定义插件

在 `_plugins` 目录下创建自定义插件：

```ruby
# _plugins/custom_filter.rb
module Jekyll
  module CustomFilter
    def reading_time(input)
      words_per_minute = 200
      words = input.split.size
      minutes = (words / words_per_minute).ceil
      "#{minutes} 分钟阅读"
    end
  end
end

Liquid::Template.register_filter(Jekyll::CustomFilter)
```

## 🎉 总结

恭喜你！现在你已经拥有了一个：

- ✨ 现代化设计的个人博客
- 🚀 完全免费的托管服务
- 📱 响应式布局
- 🎯 SEO 优化
- 💬 评论功能
- 📊 访问统计

## 🔗 有用资源

- [Jekyll 官方文档](https://jekyllrb.com/docs/)
- [GitHub Pages 指南](https://pages.github.com/)
- [Jekyll 主题库](http://jekyllthemes.org/)
- [Liquid 模板语言](https://shopify.github.io/liquid/)

---

*Happy Blogging! 🎊*