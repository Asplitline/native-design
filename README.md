# native-design

原生客户端设计规范合集，同时支持 **Claude Code** 和 **Codex**。装上后，Agent 在设计、实现或走查原生 App 界面时按平台自己的习惯来做，而不是「网页 + 移动端适配」。跨平台技术栈（React Native、Flutter 等）做的原生 App 同样适用。

两边共用同一份 `SKILL.md`：Claude Code 通过插件市场安装，Codex 通过 skills CLI（会读同一个 `marketplace.json` 找到技能）或 git 软链安装。改一处，两边一起更新。

| 插件 | 内容 |
|---|---|
| [ios-native-design](plugins/ios-native-design/skills/ios-native-design/SKILL.md) | iOS / iPadOS 交互与界面规范（依据 Apple HIG）：弹层选型、菜单与链接、导航与列表、按钮、字号、手势、触感、动效、材质、加载与启动 |

项目自己的规则与这些规范冲突时，以项目为准。

## Claude Code

### 安装

在 Claude Code 会话里：

```text
/plugin marketplace add Asplitline/native-design
/plugin install ios-native-design@native-design
```

或在终端：

```bash
claude plugin marketplace add Asplitline/native-design
```

```bash
claude plugin install ios-native-design@native-design
```

只想给某个项目装：安装时加 `--scope project`，并提交该项目的 `.claude/settings.json`；队友 clone 后同样执行一次安装命令。

### 更新

插件不写固定版本号，推到 `main` 的每个提交就是新版本。

- 手动同步：`claude plugin marketplace update native-design`
- 自动同步：`/plugin` → Marketplaces → 选 `native-design` → 打开自动更新（第三方市场默认关闭）

## Codex

Codex 从 `~/.agents/skills/`（全局）和项目里的 `.agents/skills/` 加载技能，改动通常自动生效；没生效就重启 Codex。

### 方式一：skills CLI（需要 Node.js 22.20+）

```bash
npx skills add Asplitline/native-design -g -a codex
```

更新：

```bash
npx skills update -g
```

只装到当前项目：去掉 `-g`，会装到项目的 `.agents/skills/`，并写入 `skills-lock.json`。

### 方式二：git 克隆 + 软链（不依赖 Node）

```bash
git clone https://github.com/Asplitline/native-design.git ~/.native-design
```

```bash
mkdir -p ~/.agents/skills && ln -s ~/.native-design/plugins/ios-native-design/skills/ios-native-design ~/.agents/skills/ios-native-design
```

更新：

```bash
git -C ~/.native-design pull
```

## 维护

```bash
claude plugin validate .
```

```bash
claude plugin validate ./plugins/ios-native-design
```

新增平台：在 `plugins/` 下建 `<平台>-native-design/`（`.claude-plugin/plugin.json` + `skills/<名字>/SKILL.md`），再在 `.claude-plugin/marketplace.json` 的 `plugins` 里登记。登记后 Claude Code 和 skills CLI（Codex）都能发现它。

写 `SKILL.md` 时保持两边通用：frontmatter 只用 `name` 和 `description`，正文不写某个 Agent 专属的命令或路径。

本地调试：`claude plugin marketplace add ./`，改完在会话里 `/reload-plugins`。
