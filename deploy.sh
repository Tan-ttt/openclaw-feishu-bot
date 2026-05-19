#!/bin/bash -e
# OpenClaw + 飞书机器人 一键部署脚本 (Alibaba Linux 3)
# 用法: chmod +x deploy.sh && ./deploy.sh

echo ">>> [1/5] 更新系统并安装基础工具 (git, curl)..."
sudo dnf update -y -q
sudo dnf install git curl -y -q

#NVM管理多个 Node.js 版本的工具
echo ">>> [2/5] 安装 NVM (Node Version Manager) 和 Node.js 20..."
# 安装 NVM
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
# 加载 NVM 环境变量 (在当前脚本中生效)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
# 安装并使用 Node.js 24
nvm install 24
nvm use 20

echo ">>> [3/5] 全局安装 OpenClaw..."
npm install -g openclaw

echo ">>> [4/5] 开始配置 OpenClaw (交互式输入敏感信息)..."
# 配置大模型 API Key (阿里云百炼示例)
read -p "请输入你的阿里云百炼 API Key: " API_KEY
openclaw config set --model-provider="bailian" --api-key="$API_KEY"

# 配置飞书机器人凭证
read -p "请输入飞书机器人的 App ID: " APP_ID
read -sp "请输入飞书机器人的 App Secret: " APP_SECRET
echo  # 输出一个换行，让界面更美观
openclaw config set --channel="feishu" --app-id="$APP_ID"
openclaw config set --channel="feishu" --app-secret="$APP_SECRET"

echo ">>> [5/5] 启动 OpenClaw 网关并获取配对码..."
# 在后台启动网关服务
openclaw gateway run > /tmp/bot_token.txt 2>&1 &
# 暂停2秒，等待服务启动和配对码生成
sleep 2
# 从临时文件中提取配对码并显示
echo "请将以下配对码 (Verification Code) 填入飞书开放平台:"
cat /tmp/bot_token.txt | grep -i "verification code"

echo ">>> 部署流程执行完毕！"
echo ">>> 请使用 'pm2 status' 或 'openclaw status' 检查服务运行状态。"