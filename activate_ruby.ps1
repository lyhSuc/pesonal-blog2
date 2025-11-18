# 简化的 Ruby 环境配置
$env:PATH = "E:\software\ruby\bin;" + $env:PATH
$env:RUBY_HOME = "E:\software\ruby"
Write-Host "Ruby 环境已激活" -ForegroundColor Green
& "E:\software\ruby\bin\ruby.exe" --version