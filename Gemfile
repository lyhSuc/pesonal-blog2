source 'https://rubygems.org'

# GitHub Pages 推荐使用 github-pages gem
# 这样可以确保本地环境和 GitHub Pages 环境一致
gem "github-pages", group: :jekyll_plugins

# 如果需要使用 Jekyll 4.x 的特定功能，可以使用以下配置
# gem "jekyll", "~> 4.3"

gem "minima", "~> 2.5"

# GitHub Pages 支持的插件
# 完整列表：https://pages.github.com/versions/
group :jekyll_plugins do
  gem "jekyll-feed", "~> 0.12"
  gem "jekyll-sitemap"
  gem "jekyll-paginate"
  gem "jekyll-seo-tag"
end

# Windows 和 JRuby 平台的特定依赖
platforms :mingw, :x64_mingw, :mswin, :jruby do
  gem "tzinfo", ">= 1", "< 3"
  gem "tzinfo-data"
end

# Windows 平台的文件系统监听
gem "wdm", "~> 0.1", :platforms => [:mingw, :x64_mingw, :mswin]

# 性能优化
gem "webrick", "~> 1.7"