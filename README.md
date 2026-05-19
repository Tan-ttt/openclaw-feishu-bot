# OpenClaw + 飞书机器人 一键部署脚本 (阿里云 ECS)

本项目提供了一个自动化脚本，用于在 **阿里云 ECS (Alibaba Cloud Linux)** 实例上一键部署 OpenClaw AI Agent 框架，并将其无缝对接到飞书机器人。

## 界面预览

### 1. OpenClaw 控制台（大脑控制面板）

![OpenClaw Main Console](/openclaw-main-ui.png)
> 所有对话、技能、工具和定时任务的配置中心。

### 2. 飞书端对话效果（用户交互入口）

![飞书机器人对话示例](/feishu-bot.png)
> 你在飞书中和 AI 助手直接对话的效果，所有功能都可以在这里触发。

## 前置要求

- 一个运行 **Alibaba Cloud Linux** 操作系统的 **阿里云 ECS** 实例（建议配置 2C4G 以上）。
- ECS 安全组已放行 **22 (SSH)** 和 **18789 (OpenClaw WebUI)** 端口。
- 已申请的 **大模型 API Key** (如阿里云百炼) 和 **飞书机器人凭证 (App ID, App Secret)**。

## 快速开始

1. **登录服务器**

```bash
ssh root@<你的服务器公网IP>
```

2. **下载并执行脚本**

```bash
git clone https://github.com/你的用户名/openclaw-feishu-deploy.git
cd openclaw-feishu-deploy
chmod +x deploy.sh
./deploy.sh
```

脚本执行期间，请根据提示输入你的 API Key 和飞书凭证。
❓ 常见问题

- 端口冲突：如果 18789 端口被占用，请修改 OpenClaw 配置文件中的端口号。

- 模型调用失败：请检查 API Key 是否正确，以及账户是否还有余额。
