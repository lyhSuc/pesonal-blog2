# 个人博客项目技术架构文档

## 1. 架构设计

```mermaid
graph TD
    A[用户浏览器] --> B[Flask应用]
    B --> C[读取文章文件]
    B --> D[读取分类文件]
    C --> E[渲染模板]
    D --> E
    E --> A
```

## 2. 技术栈说明

### 2.1 后端技术
- **框架**: Flask 2.0+ (轻量级Python Web框架)
- **语言**: Python 3.7+
- **数据存储**: 文本文件（初期，便于理解）
- **模板引擎**: Jinja2（Flask内置）

### 2.2 前端技术
- **HTML**: 基础HTML5结构
- **CSS**: 基础样式，使用简单的选择器
- **模板继承**: Jinja2模板系统

### 2.3 开发工具
- **代码编辑器**: VS Code（推荐）
- **Python环境**: 系统Python或Anaconda
- **浏览器**: Chrome/Firefox开发者工具

## 3. 核心功能实现思路

### 3.1 文章存储格式
使用简单的文本文件格式：
```
title: 文章标题
category: 技术分类
date: 2024-01-01
---
这里是文章内容，支持多行文本...
```

### 3.2 文件读取逻辑
1. 扫描posts文件夹中的所有.txt文件
2. 解析文件头部信息（标题、分类、日期）
3. 提取文章内容
4. 按日期排序显示

### 3.3 路由设计
```python
@app.route('/')           # 首页 - 显示所有文章
@app.route('/post/<name>') # 文章详情页
@app.route('/category/<category_name>') # 分类页面
```

## 4. 开发环境搭建步骤

### 4.1 安装Python和Flask
```bash
# 检查Python版本
python --version

# 安装Flask
pip install flask
```

### 4.2 创建项目结构
```bash
mkdir myblog
cd myblog
mkdir templates static posts
```

### 4.3 创建基础文件
- app.py（主程序）
- templates/base.html（基础模板）
- templates/index.html（首页模板）
- static/style.css（样式文件）

## 5. 关键技术点

### 5.1 文件操作
```python
# 读取文章文件示例
def read_post(filename):
    with open(f'posts/{filename}', 'r', encoding='utf-8') as f:
        content = f.read()
    return parse_post(content)
```

### 5.2 模板渲染
```python
# 渲染首页
@app.route('/')
def index():
    posts = get_all_posts()
    return render_template('index.html', posts=posts)
```

### 5.3 数据解析
```python
# 解析文章文件
def parse_post(content):
    lines = content.split('\n')
    # 解析标题、分类等信息
    # 返回字典格式
```

## 6. 学习重点

### 6.1 Python基础
- 文件读写操作
- 字符串处理
- 列表和字典的使用
- 函数定义和调用

### 6.2 Flask基础
- 路由装饰器
- 请求和响应
- 模板渲染
- 静态文件处理

### 6.3 Web基础概念
- URL和路由
- GET请求
- HTML表单基础
- 模板继承

## 7. 常见问题及解决方案

### 7.1 文件编码问题
- 使用UTF-8编码读写文件
- 处理中文内容时的注意事项

### 7.2 路径问题
- 相对路径vs绝对路径
- Flask的模板和静态文件路径

### 7.3 错误处理
- 文件不存在的情况
- 模板渲染错误
- 路由错误处理

## 8. 扩展方向

### 8.1 短期扩展
- 添加文章发布时间
- 实现简单的搜索功能
- 添加分页支持

### 8.2 中期扩展
- 使用SQLite数据库
- 添加后台管理界面
- 实现Markdown支持

### 8.3 长期扩展
- 用户登录系统
- 评论功能
- 标签系统
- RSS订阅