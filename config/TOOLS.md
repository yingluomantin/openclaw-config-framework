# TOOLS.md - Local Notes

Skills define _how_ tools work. This file is for _your_ specifics — the stuff that's unique to your setup.

## What Goes Here

Things like:

- Camera names and locations
- SSH hosts and aliases
- Preferred voices for TTS
- Speaker/room names
- Device nicknames
- Anything environment-specific

## Examples

```markdown
### Cameras

- living-room → Main area, 180° wide angle
- front-door → Entrance, motion-triggered

### SSH

- home-server → 192.168.1.100, user: admin

### TTS

- Preferred voice: "Nova" (warm, slightly British)
- Default speaker: Kitchen HomePod
```

## Why Separate?

Skills are shared. Your setup is yours. Keeping them apart means you can update skills without losing your notes, and share skills without leaking your infrastructure.

---

## 工具使用经验总结

### exec 工具

**使用场景：** 执行系统命令
**注意事项：**
- 修改配置前运行 `openclaw config validate`
- 危险命令（rm -rf）需二次确认
- 长时间运行的命令使用 `background: true`

**常见错误：**
- 配置格式错误导致 Gateway 崩溃
- 解决方法：`openclaw doctor --fix`

### browser 工具

**使用场景：** 浏览器自动化
**配置：**
- Chrome 路径: `/usr/local/bin/chrome`
- headless: true
- noSandbox: true

**注意事项：**
- 中文显示需要正确配置字体
- 截图使用 `--full-page` 获取完整页面

### 技能安装

**注意事项：**
- 大文件下载时保持网络稳定
- 安装失败时使用 `openclaw doctor --fix`
- GitHub 访问可能需要代理

---

Add whatever helps you do your job. This is your cheat sheet.
