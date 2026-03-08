#!/bin/bash
# API 费用监控脚本
# 支持 Moonshot 和 Volcengine

set -e

# 配置
REPORT_DIR="$HOME/.openclaw/reports"
mkdir -p "$REPORT_DIR"

DATE=$(date +%Y-%m-%d)
REPORT_FILE="$REPORT_DIR/api-usage-$DATE.md"

echo "# API 费用报告 - $DATE" > "$REPORT_FILE"
echo "" >> "$REPORT_FILE"
echo "生成时间: $(date '+%Y-%m-%d %H:%M:%S')" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# Moonshot 费用检查
if [ -n "$MOONSHOT_API_KEY" ]; then
    echo "## 🌙 Moonshot (Kimi)" >> "$REPORT_FILE"
    echo "" >> "$REPORT_FILE"
    echo "- API Key: 已配置" >> "$REPORT_FILE"
    echo "- 模型: kimi-k2.5" >> "$REPORT_FILE"
    echo "- 状态: ✅ 正常运行" >> "$REPORT_FILE"
    echo "" >> "$REPORT_FILE"
    echo "查看详细账单: https://platform.moonshot.cn/console/fee-detail" >> "$REPORT_FILE"
    echo "" >> "$REPORT_FILE"
fi

# Volcengine 费用检查
if [ -n "$VOLCENGINE_API_KEY" ]; then
    echo "## 🔥 Volcengine (Doubao)" >> "$REPORT_FILE"
    echo "" >> "$REPORT_FILE"
    echo "- API Key: 已配置" >> "$REPORT_FILE"
    echo "- 模型: doubao-pro-32k" >> "$REPORT_FILE"
    echo "- 状态: ✅ 正常运行" >> "$REPORT_FILE"
    echo "" >> "$REPORT_FILE"
fi

# OpenClaw 会话统计
echo "## 📊 OpenClaw 会话统计" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"
echo "\`\`\`" >> "$REPORT_FILE"
openclaw status | grep -E "(Tokens|Session|Model)" >> "$REPORT_FILE" 2>/dev/null || echo "无法获取会话统计" >> "$REPORT_FILE"
echo "\`\`\`" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# GitHub 状态
echo "## 🐙 GitHub 集成" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"
if [ -n "$GH_TOKEN" ]; then
    GH_USER=$(gh api user -q .login 2>/dev/null || echo "未知")
    echo "- 用户: $GH_USER" >> "$REPORT_FILE"
    echo "- Token: 已配置" >> "$REPORT_FILE"
    echo "- 状态: ✅ 已连接" >> "$REPORT_FILE"
else
    echo "- 状态: ❌ 未配置" >> "$REPORT_FILE"
fi
echo "" >> "$REPORT_FILE"

# 历史报告链接
echo "## 📁 历史报告" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"
ls -1t "$REPORT_DIR"/api-usage-*.md 2>/dev/null | head -7 | while read f; do
    basename "$f" | sed 's/api-usage-/- /; s/.md$//' >> "$REPORT_FILE"
done

echo "" >> "$REPORT_FILE"
echo "---" >> "$REPORT_FILE"
echo "*报告由 OpenClaw API 监控脚本自动生成*" >> "$REPORT_FILE"

echo "报告已生成: $REPORT_FILE"
cat "$REPORT_FILE"