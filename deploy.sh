#!/bin/bash

# 班级相册网站部署脚本 (优化版)
# 为 GitHub 用户 perry55555 和仓库 album 定制

# 设置变量
REPO_NAME="album.github.io"
USERNAME="perry55555"

echo "开始部署班级相册网站到 GitHub Pages..."
echo "目标仓库: https://github.com/$USERNAME/$REPO_NAME"

# 检查是否已登录GitHub CLI
echo "检查 GitHub CLI 登录状态..."
if ! gh auth status >/dev/null 2>&1; then
  echo "请先登录 GitHub CLI:"
  echo "运行 'gh auth login' 并按照提示操作"
  exit 1
fi

# 检查仓库是否已存在
echo "检查仓库是否存在..."
if gh repo view $USERNAME/$REPO_NAME >/dev/null 2>&1; then
  echo "仓库 https://github.com/$USERNAME/$REPO_NAME 已存在"
  read -p "是否要推送到现有仓库? (y/N): " -n 1 -r
  echo
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "部署已取消"
    exit 1
  fi
else
  # 创建GitHub仓库
  echo "正在创建新的GitHub仓库..."
  gh repo create $REPO_NAME --public --clone=false
fi

# 初始化git仓库（如果尚未初始化）
if [ ! -d ".git" ]; then
  echo "正在初始化git仓库..."
  git init
  git add .
  git commit -m "Initial commit: 班级相册网站"
else
  # 检查是否有未提交的更改
  if ! git diff-index --quiet HEAD --; then
    echo "检测到未提交的更改，正在添加并提交..."
    git add .
    git commit -m "Update: 班级相册网站"
  fi
fi

# 添加远程仓库并推送
echo "正在推送代码到GitHub..."
git remote remove origin 2>/dev/null  # 移除现有origin（如果存在）
git remote add origin https://github.com/$USERNAME/$REPO_NAME.git

# 确保使用main分支
if ! git show-ref --verify --quiet refs/heads/main; then
  if git show-ref --verify --quiet refs/heads/master; then
    git branch -m master main
  else
    git checkout -b main
  fi
fi

git push -u origin main --force

# 启用GitHub Pages
echo "正在启用GitHub Pages..."
gh repo edit $REPO_NAME --enable-pages

echo "=================================================="
echo "部署完成！"
echo "您的网站将在几分钟后可以通过以下链接访问："
echo "https://$USERNAME.github.io/$REPO_NAME"
echo "=================================================="
