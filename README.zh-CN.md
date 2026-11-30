# Antigravity Corner

<div align="center">

**专为 Google Antigravity 打造的全能 Token 智能分析中心与 Windows 桌面微型 HUD 仪表盘。**

[![Version](https://img.shields.io/badge/version-1.4.0-blue.svg?style=flat-square)](#)
[![License](https://img.shields.io/badge/license-MIT-green.svg?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20macOS%20%7C%20Linux-lightgrey.svg?style=flat-square)](#)

[English](README.md) | [简体中文](README.zh-CN.md)

</div>

---

## 📸 效果预览

![Antigravity Corner - Windows Floating Capsule & Micro-HUD](assets/floating-bar-preview.png)

---

## 🌟 为什么选择 Antigravity Corner？

市面上普通的 Token 统计工具往往只显示一个全局总数字。**Antigravity Corner** 将您的 Antigravity IDE 与应用升级为全方位的开发者指挥中心：不仅能精准追踪**单个独立项目**的消耗，提供**全项目排行榜**对比，还能在 Windows 桌面上常驻一个极简小巧的**微型 HUD 悬浮胶囊**，随时掌控 5 小时配额与 Agent 思考状态，彻底杜绝超时与额度枯竭焦虑。

---

## ✨ 核心独家特色

### 🪟 1. Windows 桌面常驻悬浮胶囊与极简黑曜石 HUD
- **桌面常驻无感感知**：Antigravity 最小化后，悬浮胶囊依然优雅悬浮于桌面最上层，并随 Antigravity 打开/关闭自动同步启停，完全不干扰代码编写。
- **单击呼出现代微型 HUD**：轻点胶囊即可呼出极简黑曜石弹窗卡片，采用 10px 现代大圆角设计，清晰呈现亮铂金 `5-Hour Quota` 配额百分比、圆角平滑双半圆胶囊发光进度条、当前运行大模型与微型状态点。
- **5 小时额度四色动态预警光环**：
  - 🟢 **充裕状态（≥ 70%）**：翡翠绿色光环
  - 🟡 **注意状态（50% - 69%）**：金黄琥珀色光环
  - 🟠 **预警状态（20% - 49%）**：珊瑚橙色光环
  - 🔴 **紧急状态（< 20%）**：鲜红色急救警示
- **边缘吸附自动折叠**：将胶囊拖动至屏幕左/右/上边缘，自动收缩为极简呼吸感微型手柄，随时一键展开。

### 📁 2. 单项目用量深度追踪 (`This Project`)
- **工作区自动识别**：自动根据当前打开的项目工作区绑定统计，无需手动配置。
- **逐请求级精细账本**：实时按天拆分呈现当前项目的未缓存输入 (Input)、缓存读取 (Cache)、模型输出 (Output) 以及精准折算费用。
- **活跃开发天数统计**：直观展示当前项目的开发周期与活跃度。

### 🏆 3. 全部项目用量排行榜与能效分析 (`All Projects`)
- **全局多项目综合对比**：在统一看板中横向列出本地所有参与过 AI 辅助开发的项目。
- **多维度智能排序**：支持按项目总消耗、今日消耗、活跃天数及缓存命中率 (Cache Hit Rate) 排序，轻松定位哪一个项目最耗 Token，哪一个项目 Prompt 缓存利用最充分。

### 📅 4. GitHub 风格活跃日历热力图与模型明细 (`Activity & Usage`)
- **年度用量热力图**：直观展示过去一年中每一天的 Token 消耗强度与编码活跃度。
- **模型消耗分布明细**：精确柱状图与占比表，细分 Gemini Flash、Gemini Pro、Claude Sonnet 等不同模型的消耗比例。
- **2×4 核心指标规整矩阵**：全面统揽今日、本周、本月、累计四大周期用量。

### 💱 5. 右上角多币种实时汇率折算
- **默认马币 (RM MYR)**：专为东南亚与本土开发者优化预设。
- **全球主流货币一键切换**：支持 **美元 ($ USD)**、**人民币 (¥ CNY)**、**欧元 (€ EUR)**、**港币 (HK$ HKD)**、**新台币 (NT$ TWD)**、**日元 (JP¥ JPY)** 与 **英镑 (£ GBP)**，选择后自动持久化记忆。

### 🛡️ 6. 128MB 内存固化与 100% 本地 SQLite 持久账本
- **128MB 内存上限防护**：彻底消除超长会话默认 8MB 内存上限导致的统计截断或崩溃问题。
- **本地 SQLite 安全存储 (`usage-v1`)**：每一次 Token 消耗精准落库，即便在 Antigravity 中清空或删除聊天会话，历史用量依然完整无损保留。
- **一键 JSON 全量备份**：顶部直观导出按钮，随时导出离线数据备份。

### 🔄 7. 插件内无缝自愈式自动升级
- **一键检查与更新**：直接在插件菜单点击「Check for updates」，自动从 GitHub Releases 匹配最新版本。
- **完整自愈热重启**：自动进行 SHA256 完整性校验、运行时数据备份，并在更新后平滑重载桌面悬浮窗，零手动复制门槛。

---

## 🚀 快速安装指南

### 推荐方法 A：Windows (PowerShell)
```powershell
# 克隆仓库
git clone https://github.com/WilChew/antigravity-usage.git antigravity-corner
cd antigravity-corner

# 执行安装脚本
.\install.ps1
```

### 方法 B：Linux / macOS (Bash)
```bash
git clone https://github.com/WilChew/antigravity-usage.git antigravity-corner
cd antigravity-corner
chmod +x install.sh
./install.sh
```

### 方法 C：Python 命令行安装
```bash
python manage.py install
```

> **环境依赖**：需要 Python 3.10+ 及已安装的 Google Antigravity。

---

## 🖱️ 桌面悬浮窗操作手势

| 操作 | 对应效果 |
| :--- | :--- |
| **单击悬浮胶囊** | 呼出 / 收起 5 小时配额与极简微型 HUD 卡片 |
| **按住左键拖拽** | 在桌面或多显示器之间自由移动悬浮窗 |
| **拖拽至屏幕边缘** | 自动吸附并折叠为微型边缘标签 |
| **点击边缘标签** | 恢复展开为完整悬浮胶囊 |
| **右键系统托盘图标** | 弹出快捷菜单（切换停靠、隐藏悬浮窗、打开设置、退出） |

---

## 📄 开源许可证

本项目基于 [MIT License](LICENSE) 开源，100% 免费、离线私有、不收集任何用户数据。
