# 🚀 创建 GitHub 仓库指南

## 📋 步骤 1: 创建 GitHub 仓库

### 方法一：通过 GitHub 网站（推荐）

1. **登录 GitHub**
   - 访问 [https://github.com](https://github.com)
   - 登录你的账号

2. **创建新仓库**
   - 点击右上角的 "+" 按钮
   - 选择 "New repository"

3. **填写仓库信息**
   - **Repository name**: `lyh.github.io` （替换为你的 GitHub 用户名）
   - **Description**: "My personal blog"
   - **Public/Private**: 选择 Public
   - ❌ 不要勾选 "Add a README file"
   - ❌ 不要勾选 "Add .gitignore"
   - ❌ 不要勾选 "Add a license"

4. **创建仓库**
   - 点击 "Create repository" 按钮

### 方法二：通过 GitHub CLI（可选）

如果你安装了 GitHub CLI：

```bash
# 登录 GitHub CLI
gh auth login

# 创建仓库（替换 lyh 为你的用户名）
gh repo create lyh.github.io --public --description "My personal blog"
```

## 📋 步骤 2: 推送代码到 GitHub

### 1. 连接远程仓库

```bash
# 替换 lyh 为你的 GitHub 用户名
git remote add origin https://github.com/lyh/lyh.github.io.git

# 如果远程仓库已存在，先删除再添加
git remote remove origin
git remote add origin https://github.com/lyh/lyh.github.io.git
```

### 2. 推送到 GitHub

```bash
# 推送到 main 分支
git push -u origin main

# 如果默认分支是 master
git branch -M master
git push -u origin master
```

## 📋 步骤 3: 启用 GitHub Pages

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

## 🎯 验证部署

部署完成后，访问：
```
https://lyh.github.io
```

## ⚠️ 重要提醒

1. **仓库名称必须正确**
   - 格式必须是：`your-username.github.io`
   - 用户名必须与你的 GitHub 用户名完全一致

2. **等待时间**
   - 首次部署可能需要 5-10 分钟
   - 后续更新通常 1-2 分钟内完成

3. **检查部署状态**
   - 进入仓库的 "Actions" 选项卡
   - 查看最近的部署任务是否成功
   - 如果有错误，查看详细日志

## 🎉 恭喜！

完成以上步骤后，你的现代化博客就成功部署到 GitHub Pages 了！

现在可以访问 `https://your-username.github.io` 查看你的博客了！