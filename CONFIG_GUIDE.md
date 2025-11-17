# 🚀 博客部署配置向导

欢迎使用现代化博客部署向导！请按照以下步骤配置你的个人信息。

## 📝 第一步：配置个人信息

请打开 `_config.yml` 文件，修改以下信息为你的真实信息：

### 基本信息配置
```yaml
# 修改以下信息为你的真实信息
title: "你的博客名称"                    # 例如："小明的技术博客"
description: "你的博客描述"              # 例如："分享前端开发经验和学习心得"
author: "你的姓名"                      # 例如："小明"
email: "你的邮箱"                      # 例如："xiaoming@example.com"
url: "https://你的用户名.github.io"     # 例如："https://xiaoming.github.io"
```

### 社交链接配置
```yaml
# 修改为你的社交账号
social:
  github: "你的GitHub用户名"            # 例如："xiaoming"
  twitter: "你的Twitter用户名"          # 例如："xiaoming_dev" (可选)
  linkedin: "你的LinkedIn用户名"        # 例如："xiaoming" (可选)
```

### 功能配置（可选）
```yaml
# 如果需要评论功能，注册 Disqus 并填写
disqus: "你的disqus-shortname"

# 如果需要网站分析，注册 Google Analytics 并填写
google_analytics: "G-XXXXXXXXXX"
```

## 🎨 第二步：自定义主题颜色（可选）

在 `assets/css/modern-style.css` 中，你可以修改这些 CSS 变量来自定义配色：

```css
:root {
  --primary-color: #6366f1;      /* 主色调 - 靛蓝 */
  --secondary-color: #f59e0b;    /* 辅助色 - 琥珀 */
  --accent-color: #10b981;       /* 强调色 - 翡翠绿 */
  
  /* 你可以修改为其他颜色，比如：
  --primary-color: #3b82f6;    // 蓝色
  --primary-color: #8b5cf6;    // 紫色
  --primary-color: #ef4444;    // 红色
  --primary-color: #06b6d4;    // 青色
  */
}
```

## 📸 第三步：添加头像和图片（可选）

1. 准备一张正方形的头像图片（建议 400x400px）
2. 将图片重命名为 `avatar.jpg`
3. 放入 `assets/images/` 目录
4. 在关于页面中引用：

```markdown
![头像]({{ "/assets/images/avatar.jpg" | relative_url }})
```

## 📝 第四步：创建关于页面（可选）

创建 `about.md` 文件：

```markdown
---
layout: default
title: 关于我
---

# 关于我

这里是你的个人介绍...

## 技能栈
- 前端开发：HTML, CSS, JavaScript, React, Vue
- 后端开发：Node.js, Python, Java
- 数据库：MySQL, MongoDB, PostgreSQL

## 联系方式
- 邮箱：your-email@example.com
- GitHub：[your-github-username](https://github.com/your-github-username)
```

## 🚀 第五步：准备 Git 提交

配置你的 Git 用户信息：

```bash
# 设置你的用户名
git config --global user.name "你的姓名"

# 设置你的邮箱
git config --global user.email "your-email@example.com"
```

## 📋 配置检查清单

在继续部署之前，请确认你已经完成：

- [ ] 修改了 `_config.yml` 中的个人信息
- [ ] 更新了文章中的作者信息
- [ ] 添加了头像图片（可选）
- [ ] 创建了关于页面（可选）
- [ ] 配置了 Git 用户信息
- [ ] 选择了喜欢的主题颜色（可选）

## 🎯 下一步：创建 GitHub 仓库

完成以上配置后，你就可以继续创建 GitHub 仓库了！

需要我帮你完成其他配置吗？