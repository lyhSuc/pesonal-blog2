# GitHub Pages 部署详细指南

## 🚀 完整部署步骤

### 第一步：检查并配置博客

运行部署脚本：
```bash
bash deploy.sh
```

脚本会自动：
- ✅ 检查 Git 环境
- ✅ 配置 _config.yml
- ✅ 创建 README.md
- ✅ 初始化 Git 仓库

### 第二步：创建 GitHub 仓库

1. 访问 [GitHub 新建仓库](https://github.com/new)
2. 输入仓库名称：
   - **重要**：仓库名称格式为 `你的用户名.github.io`
   - 例如：`johndoe.github.io`
3. 选择 "Public"（公开）
4. 不要勾选 "Initialize this repository with a README"
5. 点击 "Create repository"

### 第三步：推送代码到 GitHub

根据脚本提示，运行以下命令：

```bash
# 添加远程仓库（替换为你的用户名）
git remote add origin https://github.com/你的用户名/你的用户名.github.io.git

# 推送到 GitHub
git push -u origin main
```

### 第四步：启用 GitHub Pages

1. 进入你的仓库页面
2. 点击 "Settings" 选项卡
3. 滚动到 "Pages" 部分
4. 在 "Source" 部分：
   - Source: 选择 "Deploy from a branch"
   - Branch: 选择 "main" 分支
   - Folder: 选择 "/ (root)"
5. 点击 "Save"

### 第五步：验证部署

1. 等待 1-5 分钟让 GitHub 构建你的网站
2. 访问：`https://你的用户名.github.io`
3. 你应该能看到你的现代化博客！

## 📋 常见问题解决

### 问题1：推送失败
```bash
# 如果推送失败，尝试强制推送
git push -u origin main --force
```

### 问题2：页面不显示
- 检查仓库是否公开
- 确认 GitHub Pages 已启用
- 等待几分钟让构建完成
- 检查 _config.yml 配置是否正确

### 问题3：样式不加载
- 确认 baseurl 设置为空字符串
- 检查文件路径是否正确
- 查看浏览器开发者工具中的错误

### 问题4：自定义域名
如果你想使用自定义域名：
1. 在仓库根目录创建 `CNAME` 文件
2. 写入你的域名，如：`yourdomain.com`
3. 在你的域名提供商处配置 DNS 指向 GitHub Pages

## 🎨 自定义你的博客

### 修改主题颜色
编辑 `_config.yml` 中的颜色配置：
```yaml
theme_color: "#6366f1"  # 主色调
accent_color: "#f59e0b"  # 强调色
text_color: "#1f2937"   # 文字颜色
```

### 添加新文章
1. 在 `_posts` 目录创建新文件
2. 文件名格式：`YYYY-MM-DD-文章标题.md`
3. 添加 Front Matter：
```yaml
---
layout: post
title: 你的文章标题
date: 2024-01-01 12:00:00 +0800
categories: [技术, 生活]
tags: [博客, 技术]
---

文章内容...
```

### 添加页面
在根目录创建新文件，如 `about.md`：
```yaml
---
layout: page
title: 关于我
permalink: /about/
---

这里是关于页面的内容...
```

## 🔧 高级配置

### 启用评论系统
1. 注册 [Disqus](https://disqus.com)
2. 在 `_config.yml` 中添加：
```yaml
disqus: your-disqus-shortname
```

### 添加 Google Analytics
1. 注册 [Google Analytics](https://analytics.google.com)
2. 获取跟踪 ID (格式：G-XXXXXXXXXX)
3. 在 `_config.yml` 中添加：
```yaml
google_analytics: G-XXXXXXXXXX
```

### 添加社交链接
在 `_config.yml` 中配置：
```yaml
social:
  github: your-username
  twitter: your-twitter
  linkedin: your-linkedin
```

## 🎯 最佳实践

### SEO 优化
- 使用描述性的文章标题
- 添加合适的分类和标签
- 使用清晰的 URL 结构
- 配置 meta 标签

### 性能优化
- 压缩图片大小
- 使用 CDN 加速
- 最小化 CSS 和 JavaScript
- 启用浏览器缓存

### 内容管理
- 定期更新博客内容
- 使用清晰的分类系统
- 添加相关文章推荐
- 优化移动端体验

## 📞 获取帮助

如果遇到问题：
1. 检查 GitHub 状态页面
2. 查看 Jekyll 文档
3. 搜索相关错误信息
4. 在 GitHub 社区寻求帮助

---

**🎉 恭喜！你的现代化博客已经成功部署到 GitHub Pages！**

现在你可以开始分享你的技术见解、生活感悟，与世界分享你的知识和经验了！