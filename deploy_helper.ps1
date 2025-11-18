# GitHub Pages 部署助手
Write-Host "🚀 GitHub Pages 部署助手" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Green

# 检查当前Git状态
Write-Host "`n📋 当前Git状态:" -ForegroundColor Yellow
git status

# 检查远程仓库
Write-Host "`n🔗 远程仓库信息:" -ForegroundColor Yellow
$remoteUrl = git config --get remote.origin.url
if ($remoteUrl) {
    Write-Host "当前远程仓库: $remoteUrl" -ForegroundColor Green
} else {
    Write-Host "未找到远程仓库配置" -ForegroundColor Red
}

Write-Host "`n📖 部署步骤:" -ForegroundColor Cyan
Write-Host "1. 确保已在GitHub创建仓库" -ForegroundColor White
Write-Host "2. 如果仓库URL不同，请运行:" -ForegroundColor White
Write-Host "   git remote set-url origin https://github.com/YOUR_USERNAME/YOUR_REPO.git" -ForegroundColor Yellow
Write-Host "3. 然后运行: git push origin main" -ForegroundColor White

Write-Host "`n🌐 GitHub Pages设置:" -ForegroundColor Cyan
Write-Host "1. 访问: https://github.com/YOUR_USERNAME/YOUR_REPO/settings/pages" -ForegroundColor White
Write-Host "2. Source → Deploy from a branch → main → / (root) → Save" -ForegroundColor White
Write-Host "3. 等待1-5分钟部署完成" -ForegroundColor White

Write-Host "`n🎯 快速链接:" -ForegroundColor Cyan
Write-Host "创建仓库: https://github.com/new" -ForegroundColor Blue
Write-Host "仓库设置: https://github.com/YOUR_USERNAME/YOUR_REPO/settings" -ForegroundColor Blue

Write-Host "`n💡 提示: 个人站点仓库名格式: USERNAME.github.io" -ForegroundColor Yellow