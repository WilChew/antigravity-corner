# Antigravity Corner (中文文档)

<div align="center">

**专为 Google Antigravity 打造的终极 Token 消耗洞察面板与 Windows 桌面悬浮 Micro-HUD。**

[![Release](https://img.shields.io/github/v/release/WilChew/antigravity-corner?style=flat-square&color=blue)](https://github.com/WilChew/antigravity-corner/releases)
[![Stars](https://img.shields.io/github/stars/WilChew/antigravity-corner?style=flat-square&color=gold)](https://github.com/WilChew/antigravity-corner/stargazers)
[![Visitors](https://visitor-badge.laobi.icu/badge?page_id=WilChew.antigravity-usage)](https://github.com/WilChew/antigravity-corner)
[![License](https://img.shields.io/badge/license-MIT-green.svg?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20macOS%20%7C%20Linux-lightgrey.svg?style=flat-square)](#)

[English](README.md) | [简体中文](README.zh-CN.md)

</div>

---

### ⚡ 一键极速安装 (Windows PowerShell)

以当前用户身份打开 PowerShell 终端并运行：

```powershell
irm https://raw.githubusercontent.com/WilChew/antigravity-corner/main/install.ps1 | iex
```

> *无需手动 git clone。脚本自动从 GitHub 获取最新稳定发布包、校验完整性、部署并启动悬浮胶囊。*

---

## 📸 界面效果演示

<div align="center">

| 🚀 Agent 思考与执行中 (`Running`) | 💤 空闲待机与额度健康 (`Idle`) |
| :---: | :---: |
| <img src="assets/micro-hud-running.png" width="300" alt="Running State" /> | <img src="assets/micro-hud-idle.png" width="300" alt="Idle State" /> |

<br />

![Antigravity Corner - Windows 桌面悬浮胶囊与微型 HUD 弹窗](assets/floating-bar-preview.png)

</div>

---

## 🌟 为什么选择 Antigravity Corner？

大多数 Token 统计工具仅展示单一全局数字。**Antigravity Corner** 将你的 Antigravity IDE 与应用升级为全功能开发指挥中心：**单项目精准核算**、**多项目资源排行**、并在 Windows 桌面上以极低系统占用实时追踪 Agent 的思考与执行状态。

---

## ✨ 核心特色

### 🪟 1. Windows 桌面悬浮胶囊与黑曜石 Micro-HUD
- **置顶透明悬浮胶囊**：即使 Antigravity 窗口最小化，胶囊依然平滑悬浮于桌面之上，并智能跟随 Antigravity 的打开与退出生命周期。
- **单击呼出 Micro-HUD 浮窗**：轻点胶囊即可弹出精致的暗色黑曜石微型 HUD。清晰呈现高对比度 5 小时 Quota 百分比、圆润胶囊进度条、当前激活的大模型名称以及 Agent 实时工作状态。
- **动态 5 小时配额健康警报**：Logo 呼吸光环与 HUD 进度条根据剩余配额实时变换安全色阶：
  - 🟢 **充裕 (`>= 70%`)**：翡翠翠绿
  - 🟡 **适中 (`50% - 69%`)**：金珀暖黄
  - 🟠 **警告 (`20% - 49%`)**：珊瑚橙红
  - 🔴 **紧缺 (`< 20%`)**：警示鲜红
- **智能边缘贴靠收起**：拖动悬浮窗贴近任意屏幕边缘，自动收缩为极简低调的呼吸式贴边手柄，再次点击即刻复原。

### 📁 2. 单项目深度透视分析 (`This Project`)
- **自动识别当前活跃项目**：根据 Antigravity 打开的工作空间自动关联统计。
- **精细化消耗台账**：实时记录每次请求的未缓存输入、缓存读取、输出 Token 与预估花销。
- **活跃开发天数统计**：无需手动打卡，直观追踪每个项目的开发周期与活跃度。

### 🏆 3. 全部项目能耗排行榜 (`All Projects`)
- **全局工作区横向对比**：将本地所有代码工程聚合在统一的可排序排行榜中。
- **多维度性能分析**：按总 Token、今日消耗、活跃天数及缓存命中率（Cache Hit Rate）排序，揪出高能耗仓库，助你深度优化 Prompt Caching。

### 📅 4. 活跃度热力图与模型占比 (`Activity & Usage`)
- **GitHub 风格贡献热力图**：全景可视化你一年内每日的 AI 辅助编程强度。
- **全模型分类透视**：直观展示 Gemini Flash、Gemini Pro、Claude Sonnet 等不同模型的用量占比分布。
- **2×4 指标矩阵**：一目了然今日、本周、本月与历史累计 Token 与花销。

### 💱 5. 多币种即时结算切换
- **默认原生支持马来西亚林吉特 (MYR - RM)**：针对东南亚与出海开发者精心定制，实时汇率换算。
- **全球主流货币支持**：一键无缝切换 **USD ($)**、**CNY (¥)**、**EUR (€)**、**HKD (HK$)**、**TWD (NT$)**、**JPY (JP¥)** 与 **GBP (£)**，配置自动持久化。

### 🛡️ 6. 128MB 内存上限保障与 100% 离线 SQLite 账本
- **加固型内存架构**：分配 128MB 专用堆内存，彻底根除长时间海量对话导致的 8MB 内存溢出（OOM）截断崩溃。
- **本地持久化 SQLite (`usage-v1`)**：每一笔消耗数据完全保存在本地磁盘。即使清除或删除聊天会话，历史统计账本依然完好无损。
- **一键 JSON 全量备份**：随时备份与迁移数据，零外部云端依赖，保护开发者数据隐私。

### 🔄 7. 应用内平滑自愈更新
- **一键检查 GitHub 最新发布**：在插件面板中即可发现新版本。
- **无缝热更新机制**：自动下载发布包、校验 SHA256 完整性、安全备份当前数据，并在不中断桌面使用体验的前提下平滑热重载。

---

## 🚀 安装部署方式

### 方式 1：远程一键在线安装（推荐）
```powershell
irm https://raw.githubusercontent.com/WilChew/antigravity-corner/main/install.ps1 | iex
```

### 方式 2：克隆源码本地安装
```powershell
git clone https://github.com/WilChew/antigravity-corner.git antigravity-corner
cd antigravity-corner
.\install.ps1
```

### 方式 3：Linux / macOS (Bash)
```bash
git clone https://github.com/WilChew/antigravity-corner.git antigravity-corner
cd antigravity-corner
chmod +x install.sh
./install.sh
```

---

## 🖱️ 快捷操作与桌面控制

| 操作 | 对应效果 |
| :--- | :--- |
| **单击悬浮胶囊** | 呼出 / 隐藏 5 小时配额黑曜石 Micro-HUD 浮窗 |
| **按住并拖动** | 自由移动悬浮窗至任意屏幕位置（支持多显示器） |
| **拖动至屏幕边缘** | 自动吸附并收拢为极简呼吸手柄 |
| **点击吸附手柄** | 展开恢复至正常悬浮胶囊 |
| **右键系统托盘图标** | 唤出 Windows 托盘菜单（开关、吸附、设置、完全退出） |

---

## ❓ 常见问题 (FAQ)

<details>
<summary><b>如何实时监控 Google Antigravity 的 5 小时配额（5H Quota）？</b></summary>

安装完成后，**Antigravity Corner** 会在桌面启动一个跟随 Antigravity 开关的置顶悬浮胶囊。单击胶囊即可展开 Micro-HUD，实时查看 5 小时剩余配额百分比、胶囊进度条、当前模型与 Agent 状态。光环颜色会随剩余配额自动从绿（`>=70%`）变为黄（`50-69%`）、橙（`20-49%`）、红（`<20%`）。
</details>

<details>
<summary><b>如何查看单个项目的 Token 消耗与所有项目排行榜？</b></summary>

在 Antigravity 面板中切换到 **`This Project`** 即可查看当前工作区的每日请求明细与预估费用；切换到 **`All Projects`** 则可按总消耗、今日消耗、活跃天数和缓存命中率对所有本地项目进行排行。
</details>

<details>
<summary><b>长对话 / 多 Agent 运行时会出现 8MB 内存溢出崩溃吗？</b></summary>

不会。本项目专门配置了 **128MB 堆内存上限**，并将消耗明细持久化到本地 **SQLite 账本（`usage-v1`）**，即使清理会话也不会丢失历史数据。
</details>

<details>
<summary><b>会上传任何个人或代码数据到云端吗？</b></summary>

完全不会。所有统计、汇率换算与 SQLite 账本均 **100% 本地离线运行**，不依赖任何第三方云端服务。
</details>

---

## 📄 开源许可证

本项目基于 [MIT License](LICENSE) 开源。100% 本地运行、尊重隐私、自由使用。
