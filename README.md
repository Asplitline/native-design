# native-design

[English](#english) · [中文](#中文)

---

## English

Native client design guidelines for **Claude Code** and **Codex**. Once installed, the agent designs, builds and reviews native app screens the way the platform expects — not as "a website adapted for mobile". Native apps built with cross-platform stacks (React Native, Flutter, etc.) are covered too.

| Plugin | What it covers |
|---|---|
| [ios-native-design](plugins/ios-native-design/skills/ios-native-design/SKILL.md) | iOS / iPadOS interaction and UI guidelines based on Apple's Human Interface Guidelines: choosing sheets / action sheets / alerts, menus and links, navigation and lists, buttons, type sizes, gestures, haptics, motion, materials, loading and launch |

The guideline text itself is written in Chinese. When a project's own rules conflict with these guidelines, the project wins.

Both agents share the same `SKILL.md`: Claude Code installs it through the plugin marketplace; Codex installs it with the skills CLI (which reads the same `marketplace.json`) or with a git clone plus a symlink. Edit it once and both stay in sync.

### Claude Code

Install, inside a Claude Code session:

```text
/plugin marketplace add Asplitline/native-design
/plugin install ios-native-design@native-design
```

Or from a terminal:

```bash
claude plugin marketplace add Asplitline/native-design
```

```bash
claude plugin install ios-native-design@native-design
```

To install for a single project, add `--scope project` and commit that project's `.claude/settings.json`; teammates run the install command once after cloning.

Updates: Claude Code picks up a new release only when the plugin `version` changes (see [Versions](#versions)).

- Manual: `claude plugin marketplace update native-design`, then `claude plugin update ios-native-design@native-design`
- Automatic: `/plugin` → Marketplaces → `native-design` → enable auto-update (off by default for third-party marketplaces)

### Codex

Codex loads skills from `~/.agents/skills/` (global) and `.agents/skills/` inside a project. Changes are usually picked up automatically; restart Codex if not.

Option 1 — skills CLI (requires Node.js 22.20+):

```bash
npx skills add Asplitline/native-design -g -a codex
```

Update:

```bash
npx skills update -g
```

Drop `-g` to install into the current project's `.agents/skills/` (recorded in `skills-lock.json`).

Option 2 — git clone plus symlink (no Node needed):

```bash
git clone https://github.com/Asplitline/native-design.git ~/.native-design
```

```bash
mkdir -p ~/.agents/skills && ln -s ~/.native-design/plugins/ios-native-design/skills/ios-native-design ~/.agents/skills/ios-native-design
```

Update:

```bash
git -C ~/.native-design pull
```

### Versions

Each plugin carries a semantic version, written in two places that must match: `version` in `plugins/<plugin>/.claude-plugin/plugin.json` and `metadata.version` in the skill's `SKILL.md` frontmatter. Every release has a [CHANGELOG](CHANGELOG.md) entry and a git tag `<plugin>-v<version>`.

Check what you have against the latest release:

| Where | Installed version | Latest |
|---|---|---|
| Claude Code | `claude plugin list` → `Version` | [CHANGELOG](CHANGELOG.md) / [tags](https://github.com/Asplitline/native-design/tags) |
| Codex | the `version:` line near the top of `~/.agents/skills/ios-native-design/SKILL.md` | same |

### Maintaining

Release a new version:

```bash
scripts/release.sh ios-native-design 0.3.0
```

It updates both version fields; then add a `### 0.3.0 — <date>` entry to `CHANGELOG.md`, merge, and tag `ios-native-design-v0.3.0`. CI runs `scripts/release.sh --check` on every PR and fails if the two versions differ or the CHANGELOG entry is missing.

```bash
claude plugin validate .
```

```bash
claude plugin validate ./plugins/ios-native-design
```

To add a platform, create `plugins/<platform>-native-design/` (`.claude-plugin/plugin.json` + `skills/<name>/SKILL.md`) and register it under `plugins` in `.claude-plugin/marketplace.json`. Both Claude Code and the skills CLI (Codex) will find it.

Keep `SKILL.md` agent-neutral: the frontmatter holds only `name`, `description` and `metadata.version`, and the body avoids commands or paths specific to one agent. Put lookup tables in the skill's `references/` folder and link them from `SKILL.md`.

For local testing: `claude plugin marketplace add ./`, then `/reload-plugins` in a session after each edit.

---

## 中文

原生客户端设计规范合集，同时支持 **Claude Code** 和 **Codex**。装上后，Agent 在设计、实现或走查原生 App 界面时按平台自己的习惯来做，而不是「网页 + 移动端适配」。跨平台技术栈（React Native、Flutter 等）做的原生 App 同样适用。

| 插件 | 内容 |
|---|---|
| [ios-native-design](plugins/ios-native-design/skills/ios-native-design/SKILL.md) | iOS / iPadOS 交互与界面规范（依据 Apple HIG）：弹层选型、菜单与链接、导航与列表、按钮、字号、手势、触感、动效、材质、加载与启动 |

项目自己的规则与这些规范冲突时，以项目为准。

两边共用同一份 `SKILL.md`：Claude Code 通过插件市场安装，Codex 通过 skills CLI（会读同一个 `marketplace.json` 找到技能）或 git 软链安装。改一处，两边一起更新。

### Claude Code

安装，在 Claude Code 会话里：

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

更新：只有插件的 `version` 变了，Claude Code 才会拿到新版本（见 [版本](#版本)）。

- 手动同步：`claude plugin marketplace update native-design`，再 `claude plugin update ios-native-design@native-design`
- 自动同步：`/plugin` → Marketplaces → 选 `native-design` → 打开自动更新（第三方市场默认关闭）

### Codex

Codex 从 `~/.agents/skills/`（全局）和项目里的 `.agents/skills/` 加载技能，改动通常自动生效；没生效就重启 Codex。

方式一：skills CLI（需要 Node.js 22.20+）

```bash
npx skills add Asplitline/native-design -g -a codex
```

更新：

```bash
npx skills update -g
```

只装到当前项目：去掉 `-g`，会装到项目的 `.agents/skills/`，并写入 `skills-lock.json`。

方式二：git 克隆 + 软链（不依赖 Node）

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

### 版本

每个插件有一个语义化版本号，写在两处且必须一致：`plugins/<插件>/.claude-plugin/plugin.json` 的 `version`，和技能 `SKILL.md` frontmatter 的 `metadata.version`。每次发版都在 [CHANGELOG](CHANGELOG.md) 记一条，并打 git tag `<插件>-v<版本>`。

看本机装的是不是最新：

| 在哪 | 本机版本 | 最新版本 |
|---|---|---|
| Claude Code | `claude plugin list` 里的 `Version` | [CHANGELOG](CHANGELOG.md) / [tags](https://github.com/Asplitline/native-design/tags) |
| Codex | `~/.agents/skills/ios-native-design/SKILL.md` 开头的 `version:` 一行 | 同上 |

### 维护

发新版本：

```bash
scripts/release.sh ios-native-design 0.3.0
```

脚本会同时改两处版本号；然后在 `CHANGELOG.md` 加「### 0.3.0 — 日期」条目，合并后打 tag `ios-native-design-v0.3.0`。CI 在每个 PR 上跑 `scripts/release.sh --check`，两处版本不一致或 CHANGELOG 缺条目就失败。

```bash
claude plugin validate .
```

```bash
claude plugin validate ./plugins/ios-native-design
```

新增平台：在 `plugins/` 下建 `<平台>-native-design/`（`.claude-plugin/plugin.json` + `skills/<名字>/SKILL.md`），再在 `.claude-plugin/marketplace.json` 的 `plugins` 里登记。登记后 Claude Code 和 skills CLI（Codex）都能发现它。

写 `SKILL.md` 时保持两边通用：frontmatter 只放 `name`、`description` 和 `metadata.version`，正文不写某个 Agent 专属的命令或路径。查表类内容放到技能的 `references/` 目录，在 `SKILL.md` 里链过去。

本地调试：`claude plugin marketplace add ./`，改完在会话里 `/reload-plugins`。
