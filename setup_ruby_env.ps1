# Ruby 环境配置脚本
# 用于设置 E:/software/ruby 的环境变量

Write-Host "正在配置 Ruby 环境..." -ForegroundColor Green

# 设置 Ruby 路径
$rubyPath = "E:\software\ruby\bin"
$rubyHome = "E:\software\ruby"

# 检查 Ruby 是否已安装
if (Test-Path "$rubyHome\bin\ruby.exe") {
    Write-Host "✅ Ruby 已安装在: $rubyHome" -ForegroundColor Green
    
    # 临时设置环境变量
    $env:RUBY_HOME = $rubyHome
    $env:PATH = "$rubyPath;" + $env:PATH
    
    # 测试 Ruby
    & "$rubyHome\bin\ruby.exe" --version
    
    Write-Host "✅ Ruby 环境变量已设置" -ForegroundColor Green
    Write-Host "💡 提示: 要使环境变量永久生效，请手动添加到系统环境变量" -ForegroundColor Yellow
    Write-Host "   控制面板 → 系统 → 高级系统设置 → 环境变量" -ForegroundColor Yellow
    Write-Host "   在 PATH 中添加: $rubyPath" -ForegroundColor Yellow
    Write-Host "   新建 RUBY_HOME 变量: $rubyHome" -ForegroundColor Yellow
} else {
    Write-Host "❌ Ruby 未找到，请检查安装路径" -ForegroundColor Red
}

Write-Host "`n🔧 常用命令:" -ForegroundColor Cyan
Write-Host "   bundle install     - 安装 Jekyll 依赖" -ForegroundColor White
Write-Host "   jekyll build       - 构建静态网站" -ForegroundColor White
Write-Host "   jekyll serve       - 本地预览 (http://localhost:4000)" -ForegroundColor White