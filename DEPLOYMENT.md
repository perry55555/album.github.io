# 班级相册网站部署指南

## 部署平台选择

我们推荐使用以下免费平台之一来部署您的班级相册网站：

1. **GitHub Pages** - 完全免费，与GitHub仓库集成
2. **Netlify** - 免费，支持自动部署和自定义域名
3. **Vercel** - 免费，支持现代开发工作流

## GitHub Pages 部署步骤

### 1. 创建 GitHub 账户
如果您还没有 GitHub 账户，请访问 [github.com](https://github.com) 注册一个免费账户。

### 2. 创建新的仓库
1. 登录到您的 GitHub 账户
2. 点击右上角的 "+" 号，选择 "New repository"
3. 为仓库命名（例如：class-album）
4. 选择设为 Public（公共）
5. 不要初始化 README、.gitignore 或 license
6. 点击 "Create repository"

### 3. 本地配置 Git
在您的班级相册网站目录中执行以下命令：

```bash
cd /home/admin/workspace/class_album
git init
git add .
git commit -m "Initial commit"
```

### 4. 连接到 GitHub 仓库
```bash
git remote add origin https://github.com/您的用户名/您的仓库名.git
git branch -M main
git push -u origin main
```

### 5. 启用 GitHub Pages
1. 在 GitHub 仓库页面，点击 "Settings" 选项卡
2. 在左侧菜单中找到 "Pages"
3. 在 "Source" 部分，选择 "Deploy from a branch"
4. 选择分支 "main" 和文件夹 "/(root)"
5. 点击 "Save"

### 6. 访问您的网站
几分钟后，您的网站将可以通过以下地址访问：
```text
https://您的用户名.github.io/album.github.io/
```

## Netlify 部署步骤

### 1. 创建 Netlify 账户
访问 [netlify.com](https://netlify.com) 并使用 GitHub、GitLab 或电子邮件注册。

### 2. 部署网站
1. 登录到 Netlify
2. 点击 "New site from Git"
3. 选择您的 Git 提供商（GitHub、GitLab 等）
4. 授权 Netlify 访问您的仓库
5. 选择包含班级相册网站的仓库
6. 设置构建设置：
   - Build command: 留空（静态网站不需要构建）
   - Publish directory: 留空或输入 "/"
7. 点击 "Deploy site"

### 3. 自定义域名（可选）
1. 在 Netlify 仪表板中，进入您的网站设置
2. 点击 "Domain settings"
3. 添加自定义域名并按照说明操作

## Vercel 部署步骤

### 1. 创建 Vercel 账户
访问 [vercel.com](https://vercel.com) 并使用 GitHub、GitLab 或电子邮件注册。

### 2. 部署网站
1. 登录到 Vercel
2. 点击 "New Project"
3. 导入包含班级相册网站的 Git 仓库
4. 设置项目：
   - Framework Preset: 选择 "Other"
   - Root Directory: 留空
   - Build and Output Settings: 保持默认
5. 点击 "Deploy"

## 微信浏览器访问

所有推荐的部署平台都支持 HTTPS，确保您的网站可以在微信浏览器中正常访问。

## 注意事项

1. 由于我们创建的是示例文件（空文件），实际部署时请替换为真实的视频和图片文件。
2. 视频文件较大时，建议使用云存储服务（如阿里云OSS、腾讯云COS）来存储视频文件，以减少网站加载时间。
3. 如果需要在移动设备上使用，确保视频格式为 MP4 (H.264)，这是在所有浏览器中兼容性最好的格式。

## 故障排除

1. 如果网站无法访问，请检查：
   - 所有文件是否已正确推送到仓库
   - GitHub Pages 是否已正确启用
   - 文件路径是否正确

2. 如果视频无法播放，请检查：
   - 视频文件是否存在且路径正确
   - 视频格式是否为 MP4
   - 文件大小是否超出平台限制

3. 如果在微信中无法播放，请检查：
   - 网站是否通过 HTTPS 访问
   - 是否正确处理了微信浏览器的兼容性问题 
