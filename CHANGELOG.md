# Changelog

版本号同时写在 `plugins/<插件>/.claude-plugin/plugin.json` 的 `version` 和对应 `SKILL.md` frontmatter 的 `metadata.version`，用 `scripts/release.sh` 一起改。

## ios-native-design

### 0.2.0 — 2026-12-03

- 新增：颜色与深色模式、无障碍（对比度、VoiceOver、字号放大、跟随系统设置）、安全区与 SF Symbols、iPad 与窗口尺寸、权限账号设置。
- 新增：控件怎么选（开关、分段控件、选择器、Stepper、进度、搜索、输入、撤销），详表放在 `references/controls.md`。
- 新增：一级页大标题、左边缘返回手势不可禁用、设置类内容用分组列表。
- 新增：验收打分（0–4 原生程度）和截图、深色、最大字号的验收要求；自查清单从 10 条扩到 14 条。
- 开始维护版本号。

### 0.1.0 — 2026-12-02

- 首版：网页习惯对照、弹层选型、菜单与链接、导航与列表、按钮、文字、输入、手势、反馈触感动效、材质、加载启动、Web view、交付前自查。
