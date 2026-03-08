#!/bin/bash
# OpenClaw 配置框架安装脚本
# 一键部署 OpenClaw 配置和技能

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OPENCLAW_DIR="$HOME/.openclaw"
WORKSPACE_DIR="$OPENCLAW_DIR/workspace"

echo "🦞 OpenClaw 配置框架安装脚本"
echo "=============================="
echo ""

# 检查 OpenClaw 是否已安装
if ! command -v openclaw &> /dev/null; then
    echo "❌ OpenClaw 未安装，请先安装 OpenClaw"
    echo "   安装指南: https://docs.openclaw.ai"
    exit 1
fi

echo "✅ OpenClaw 已安装"

# 创建目录结构
echo ""
echo "📁 创建目录结构..."
mkdir -p "$WORKSPACE_DIR"
mkdir -p "$WORKSPACE_DIR/memory"
mkdir -p "$OPENCLAW_DIR/skills"
mkdir -p "$OPENCLAW_DIR/extensions"
mkdir -p "$OPENCLAW_DIR/reports"
mkdir -p "$OPENCLAW_DIR/scripts"

# 备份现有配置
if [ -f "$OPENCLAW_DIR/openclaw.json" ]; then
    echo ""
    echo "💾 备份现有配置..."
    cp "$OPENCLAW_DIR/openclaw.json" "$OPENCLAW_DIR/openclaw.json.backup.$(date +%Y%m%d%H%M%S)"
    echo "   备份已保存"
fi

# 安装配置文件
echo ""
echo "📝 安装配置文件..."

# 复制配置文件（不覆盖已有文件）
for file in AGENTS.md SOUL.md USER.md TOOLS.md IDENTITY.md; do
    if [ -f "$WORKSPACE_DIR/$file" ]; then
        echo "   ⚠️  $file 已存在，跳过"
    else
        cp "$SCRIPT_DIR/config/$file" "$WORKSPACE_DIR/"
        echo "   ✅  $file 已安装"
    fi
done

# 处理 openclaw.json
echo ""
echo "⚙️  配置 openclaw.json..."
if [ -f "$OPENCLAW_DIR/openclaw.json" ]; then
    echo "   ⚠️  openclaw.json 已存在"
    echo "   请手动合并配置或备份后重新运行"
    echo "   模板文件: $SCRIPT_DIR/config/openclaw.json.template"
else
    cp "$SCRIPT_DIR/config/openclaw.json.template" "$OPENCLAW_DIR/openclaw.json"
    echo "   ✅ openclaw.json 已安装"
    echo ""
    echo "⚠️  请编辑 $OPENCLAW_DIR/openclaw.json 并替换以下占位符:"
    echo "   - YOUR_FEISHU_APP_ID"
    echo "   - YOUR_FEISHU_APP_SECRET"
    echo "   - YOUR_GATEWAY_TOKEN"
fi

# 安装技能
echo ""
echo "🔧 安装技能..."

# 安装 feishu 扩展
if [ -d "$OPENCLAW_DIR/extensions/feishu" ]; then
    echo "   ✅ feishu 扩展已安装"
else
    echo "   📦 安装 feishu 扩展..."
    openclaw skills install feishu || echo "   ⚠️  feishu 安装失败，请手动安装"
fi

# 安装其他技能
SKILLS=("clawhub" "healthcheck" "mcporter" "oracle" "skill-creator" "tmux" "video-frames" "weather")
for skill in "${SKILLS[@]}"; do
    echo "   📦 检查 $skill..."
    # 这里可以添加技能安装逻辑
done

# 安装 API 监控脚本
echo ""
echo "📊 安装 API 监控脚本..."
if [ -f "$SCRIPT_DIR/scripts/api-usage-report.sh" ]; then
    cp "$SCRIPT_DIR/scripts/api-usage-report.sh" "$OPENCLAW_DIR/scripts/"
    chmod +x "$OPENCLAW_DIR/scripts/api-usage-report.sh"
    echo "   ✅ API 监控脚本已安装"
fi

# 验证配置
echo ""
echo "🔍 验证配置..."
if openclaw config validate; then
    echo "   ✅ 配置验证通过"
else
    echo "   ❌ 配置验证失败，请检查配置文件"
    exit 1
fi

# 重启 Gateway
echo ""
echo "🔄 重启 Gateway..."
if openclaw gateway restart; then
    echo "   ✅ Gateway 已重启"
else
    echo "   ⚠️  Gateway 重启失败，请手动重启"
fi

echo ""
echo "=============================="
echo "🎉 安装完成！"
echo ""
echo "📋 后续步骤:"
echo "1. 编辑 ~/.openclaw/openclaw.json 替换占位符"
echo "2. 配置 API Keys (MOONSHOT_API_KEY, VOLCENGINE_API_KEY)"
echo "3. 运行 'openclaw status' 检查状态"
echo "4. 开始对话测试"
echo ""
echo "📚 文档: $SCRIPT_DIR/docs/"
echo "🛠️  配置: ~/.openclaw/"
echo ""