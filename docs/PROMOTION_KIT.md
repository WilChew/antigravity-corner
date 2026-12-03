# Antigravity Corner - 社区推广与曝光全套攻略 (Promotion Launch Kit)

> 本文档为你准备了向全球和中文极客社区宣传推广 **Antigravity Corner** 的即抄即用文案、发布节点建议与 GitHub SEO 配置指南。

---

## 📌 目录
1. [GitHub 仓库 SEO 配置（5 分钟操作）](#1-github-仓库-seo-配置5-分钟操作)
2. [V2EX 中文极客社区发布方案](#2-v2ex-中文极客社区发布方案)
3. [Reddit 海外开发者社区发布方案](#3-reddit-海外开发者社区发布方案)
4. [X / Twitter 精炼推文方案](#4-x--twitter-精炼推文方案)
5. [掘金 / 少数派 / 即刻 社区方案](#5-掘金--少数派--即刻-社区方案)

---

## 1. GitHub 仓库 SEO 配置（5 分钟操作）

在 GitHub 网页端进入你的仓库 [WilChew/antigravity-corner](https://github.com/WilChew/antigravity-corner)：

### A. 设置 Topics (标签)
在仓库主页右上角齿轮 ⚙️（About 区域）点击并添加以下标签：
```text
antigravity, antigravity-ide, antigravity-plugin, token-tracker, developer-tools, gemini, hud, productivity
```

### B. 设置 About 简介 (Description)
```text
The Ultimate Developer Token Intelligence & Desktop Micro-HUD for Google Antigravity. Live 5H quota, project leaderboards, and offline SQLite ledger.
```

### C. 设置 Social Preview 封面图
在 **Settings -> General -> Social preview** 中，上传：
`assets/floating-bar-preview.png`

---

## 2. V2EX 中文极客社区发布方案

- **建议节点**：`程序员` (`/go/programmer`) 或 `分享发现` (`/go/share`)
- **建议发布时间**：工作日上午 10:00 - 11:30 或晚上 20:30 - 22:00

### 帖子标题：
```text
给 Google Antigravity 做了一个桌面悬浮 Micro-HUD 与单项目 Token 账本插件：Antigravity Corner
```

### 帖子内容（Markdown 直接复制）：
```markdown
使用 Google Antigravity 写代码时，经常会遇到几个痛点：
1. 跑重度 Agent 任务时，根本不知道什么时候把 5 小时配额（5H Quota）打满了，经常写到一半突然碰壁。
2. 传统 Token 统计只给一个全局天文数字，无法看清【当前正在写的单一项目】究竟烧了多少 Token，各个 Repo 之间的花销排名更是无从对比。
3. 之前自带的统计面板在长会话时容易突破 8MB 内存上限崩溃。

因此我开发了 **Antigravity Corner**，将其打造成一个极简轻量的 Antigravity 伴侣插件：

### ✨ 核心功能
- 🪟 **桌面悬浮 Micro-HUD**：永远置顶的透明悬浮胶囊，单击即弹出黑曜石暗黑 HUD，实时呈现 5 小时 Quota 百分比与呼吸进度条，根据配额健康度自动变色（绿/黄/橙/红）。支持拖拽与屏幕边缘贴靠隐藏。
- 📁 **单项目深度透视 (`This Project`)**：自动识别当前活跃工程，精准记录未缓存、缓存命中与输出 Token 明细及预估费用。
- 🏆 **全部项目排行榜 (`All Projects`)**：本地所有工作区统一排行，对比总 Token 与缓存命中率，揪出资源大户。
- 📅 **GitHub 风格热力图**：全景可视化每日 AI 编码强度与多模型配比。
- 🛡️ **128MB 专用内存上限 + 本地 SQLite**：彻底杜绝 OOM，数据 100% 离线安全。
- 💱 **多币种实时切换**：支持 MYR、USD、CNY、EUR、HKD、TWD、JPY、GBP。

### ⚡ 一键极速安装（Windows PowerShell）
无需手动 git clone，在 PowerShell 中直接运行：
```powershell
irm https://raw.githubusercontent.com/WilChew/antigravity-corner/main/install.ps1 | iex
```

- **开源地址**：https://github.com/WilChew/antigravity-corner
- 欢迎大家体验并提出改进建议，如果觉得顺手求个 Star ⭐️！
```

---

## 3. Reddit 海外开发者社区发布方案

- **建议 Subreddit**：`r/GoogleGemini`, `r/LocalLLaMA`, `r/webdev`
- **建议发布时间**：北京时间 21:00 - 24:00 (美东时间 8:00 - 11:00 晨间黄金时段)

### Title:
```text
[OC] Antigravity Corner: An Always-on-Top Desktop Micro-HUD & Per-Project Token Intelligence for Google Antigravity (Open Source)
```

### Post Content (Markdown):
```markdown
Hey everyone! 👋

While using Google Antigravity for intensive coding sessions, I always found myself anxious about suddenly hitting the rolling 5-hour quota limit without warning. Also, default statistics only provided a global aggregate without showing how much tokens each specific repository was actually burning.

To solve this, I built **Antigravity Corner** – a lightweight, zero-latency desktop HUD and per-project token command center.

### 🚀 Key Features:
- **🪟 Desktop Micro-HUD**: An always-on-top obsidian floating pill synced with Antigravity. One click expands a sleek popover displaying your live 5-hour quota % with a dynamic health-graded progress bar (Green -> Yellow -> Orange -> Red). Includes edge-docking support.
- **📁 Per-Project Granular Accounting**: Automatically tracks the active workspace. Inspect uncached prompt tokens, cached prompt reads, completion tokens, and real-time costs per project.
- **🏆 Multi-Project Leaderboard**: Rank all local repositories by total tokens, daily usage, and cache hit rate to optimize your prompt caching strategy.
- **📅 Activity Calendar Heatmap**: GitHub-style annual contribution matrix & multi-model breakdown (Gemini 2.5 Flash, 3.8 Flash, Pro, Sonnet).
- **🛡️ 128MB Memory Budget & Offline SQLite**: Zero risk of 8MB memory truncation during long subagent runs; 100% private local ledger.
- **💱 Multi-Currency**: Instant switching across USD, CNY, EUR, MYR, JPY, GBP, etc.

### ⚡ 1-Line Quick Install (Windows PowerShell)
```powershell
irm https://raw.githubusercontent.com/WilChew/antigravity-corner/main/install.ps1 | iex
```

- **GitHub Repository**: https://github.com/WilChew/antigravity-corner
- 100% open-source (MIT). Would love to hear your feedback, feature ideas, and contributions!
```

---

## 4. X / Twitter 精炼推文方案

### Tweet 1 (Main Post with Screenshot):
```text
Built an always-on-top desktop Micro-HUD & per-project token tracker for Google Antigravity: Antigravity Corner 🚀

✨ Live 5H Quota Health Bar
✨ Per-Project Cost Breakdown
✨ Repo Efficiency Leaderboard
✨ 100% Offline SQLite Ledger

Try it with 1 line of PowerShell:
irm https://raw.githubusercontent.com/WilChew/antigravity-corner/main/install.ps1 | iex

GitHub: https://github.com/WilChew/antigravity-corner

#Antigravity #Gemini #DevTools #OpenSource #BuildInPublic
```
*(配图：上传 `assets/floating-bar-preview.png` 或 `assets/micro-hud-running.png`)*

---

## 5. 掘金 / 少数派 / 即刻 社区方案

### 标题：
```text
写了个 Antigravity 桌面悬浮窗插件，再也不怕 5 小时 Token 额度突然用光了！
```

### 核心亮点速记：
1. **痛点切入**：AI Agent 自动化越来越强，但经常不知道当前跑的任花费了多少、5 小时配额还剩多少。
2. **产品形态**：桌面透明药丸胶囊，不占屏幕空间；支持单击展开微型仪表盘，边缘自动吸附收起。
3. **数据沉淀**：把每个项目各自消耗的 Token 与花费记录得清清楚楚，提供类似 GitHub 的年度绿格子热力图。
4. **一键运行**：在 PowerShell 输入 `irm https://raw.githubusercontent.com/WilChew/antigravity-corner/main/install.ps1 | iex` 立即体验。

---

## 6. 阮一峰《科技爱好者周刊》（`ruanyf/weekly`）自荐模板

前往 [ruanyf/weekly Issues](https://github.com/ruanyf/weekly/issues/new) 提交新 Issue：

- **Issue 标题**：
  ```text
  自荐开源项目：Antigravity Corner - Google Antigravity 桌面悬浮 Micro-HUD 与单项目 Token 账本
  ```
- **Issue 内容**：
  ```markdown
  - 项目名称：Antigravity Corner
  - 仓库地址：https://github.com/WilChew/antigravity-corner
  - 开源协议：MIT
  - 一句话介绍：专为 Google Antigravity 打造的 Windows 桌面悬浮 Micro-HUD 与本地单项目 Token 账本插件，实时监控 5 小时配额健康度、多项目能耗排行与热力图，100% 离线 SQLite 存储。
  - 界面预览：
  ![Antigravity Corner](https://raw.githubusercontent.com/WilChew/antigravity-corner/main/assets/social-preview.png)
  ```

---

## 7. GitHub Awesome 清单 PR 模板

在 GitHub 搜索 `awesome-antigravity`、`awesome-gemini`、`awesome-ai-devtools` 等仓库，Fork 后在对应列表下提 PR 添加以下 1 行：

```markdown
- [Antigravity Corner](https://github.com/WilChew/antigravity-corner) - Always-on-top Windows desktop Micro-HUD, 5H quota health indicator, per-project token analytics, and offline SQLite ledger for Google Antigravity.
```

