# OpenClaw 个人配置框架

> 基于 OpenClaw 的个人 AI 助手配置框架，一键部署，快速恢复

---

## ✨ 特性

- **一键部署** - 新设备快速恢复完整配置
- **配置版本控制** - Git 管理配置变更
- **技能自动安装** - 自动安装常用技能
- **安全脱敏** - 敏感信息使用占位符，安全共享

---

## 📁 框架结构

```
openclaw-config-framework/
├── config/                     # 配置文件
│   ├── openclaw.json.template  # OpenClaw 配置模板（脱敏）
│   ├── AGENTS.md              # 代理行为规则
│   ├── SOUL.md                # 身份设定
│   ├── USER.md                # 用户信息
│   ├── TOOLS.md               # 工具配置
│   └── IDENTITY.md            # 身份标识
├── scripts/                    # 实用脚本
│   └── api-usage-report.sh    # API 费用监控
├── docs/                       # 文档
├── skills/                     # 第三方技能
├── install.sh                  # 安装脚本
└── README.md                   # 本文件
```

---

## 🚀 快速开始

### 1. 克隆仓库

```bash
git clone https://github.com/YOUR_USERNAME/openclaw-config-framework.git
cd openclaw-config-framework
```

### 2. 运行安装脚本

```bash
chmod +x install.sh
./install.sh
```

### 3. 配置敏感信息

编辑 `~/.openclaw/openclaw.json`，替换以下占位符：

```json
{
  "channels": {
    "feishu": {
      "appId": "YOUR_FEISHU_APP_ID",
      "appSecret": "YOUR_FEISHU_APP_SECRET"
    }
  },
  "gateway": {
    "auth": {
      "token": "YOUR_GATEWAY_TOKEN"
    }
  }
}
```

### 4. 配置环境变量

添加到 `~/.bashrc`：

```bash
# OpenClaw API Keys
export MOONSHOT_API_KEY="your-moonshot-api-key"
export VOLCENGINE_API_KEY="your-volcengine-api-key"
export GH_TOKEN="your-github-token"  # 可选
```

### 5. 验证安装

```bash
openclaw config validate
openclaw status
```

---

## ⚙️ 配置说明

### 模型配置

- **主模型**: Kimi K2.5 (Moonshot)
- **备用模型**: Doubao Pro 32K (Volcengine)
- **图片生成**: Doubao (Volcengine)

### 缓存配置

- **TTL**: 30分钟
- **软裁剪**: 50% 触发
- **硬清理**: 30% 触发

### 记忆配置

- **L1 工作记忆**: 当前会话
- **L2 短期记忆**: `memory/YYYY-MM-DD.md`
- **L3 长期记忆**: `MEMORY.md`

---

## 🔧 已安装技能

### 官方技能
- ✅ feishu-doc - 飞书文档
- ✅ feishu-drive - 飞书云盘
- ✅ feishu-perm - 飞书权限
- ✅ feishu-wiki - 飞书知识库
- ✅ clawhub - Skill 管理
- ✅ healthcheck - 健康检查
- ✅ mcporter - MCP 服务器
- ✅ oracle - CLI 最佳实践
- ✅ skill-creator - 创建 Skill
- ✅ tmux - 终端会话
- ✅ video-frames - 视频帧提取
- ✅ weather - 天气查询

### 第三方技能
- ✅ notebooklm - NotebookLM 查询
- ✅ xiaohongshu - 小红书工具
- ✅ openclaw-wecom-channel - 企业微信

---

## 🛡️ 安全特性

- **Token 优化**: 30分钟缓存 TTL，节省 50-75% Tokens
- **安全配置**: 仅本地绑定，无外网暴露
- **Skill 审计**: 第三方 Skill 已检查，无恶意代码
- **定期审计**: 内置安全审计脚本

---

## 📊 监控工具

### API 费用监控

```bash
# 生成每日报告
~/.openclaw/scripts/api-usage-report.sh

# 查看报告
cat ~/.openclaw/reports/api-usage-$(date +%Y-%m-%d).md
```

### 安全审计

```bash
# 运行安全审计
openclaw security audit --deep
```

---

## 📝 更新框架

```bash
# 拉取最新配置
git pull origin main

# 重新运行安装脚本
./install.sh
```

---

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

---

## 📄 许可

MIT License

---

**创建时间**: 2026-03-08  
**版本**: v1.0  
**维护者**: 嘤落满庭
