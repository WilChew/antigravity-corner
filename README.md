# Antigravity Corner

<div align="center">

**The Ultimate Developer Token Intelligence & Desktop Micro-HUD for Google Antigravity.**

[![Release](https://img.shields.io/github/v/release/WilChew/antigravity-corner?style=flat-square&color=blue)](https://github.com/WilChew/antigravity-corner/releases)
[![Stars](https://img.shields.io/github/stars/WilChew/antigravity-corner?style=flat-square&color=gold)](https://github.com/WilChew/antigravity-corner/stargazers)
[![Visitors](https://visitor-badge.laobi.icu/badge?page_id=WilChew.antigravity-usage)](https://github.com/WilChew/antigravity-corner)
[![License](https://img.shields.io/badge/license-MIT-green.svg?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20macOS%20%7C%20Linux-lightgrey.svg?style=flat-square)](#)

[English](README.md) | [简体中文](README.zh-CN.md)

</div>

---

### ⚡ Instant One-Line Install (Windows PowerShell)

Open PowerShell as your current user and run:

```powershell
irm https://raw.githubusercontent.com/WilChew/antigravity-corner/main/install.ps1 | iex
```

> *No manual git clone required. Automatically downloads the latest verified release, verifies integrity, and registers the plugin.*

---

## 📸 Showcase & Preview

<div align="center">

| 🚀 Active Agent Execution (`Running`) | 💤 Standby & Quota Health (`Idle`) |
| :---: | :---: |
| <img src="assets/micro-hud-running.png" width="300" alt="Running State" /> | <img src="assets/micro-hud-idle.png" width="300" alt="Idle State" /> |

<br />

![Antigravity Corner - Windows Floating Capsule & Micro-HUD](assets/floating-bar-preview.png)

</div>

---

## 🌟 Why Antigravity Corner?

Most token monitors only display a single global token number. **Antigravity Corner** turns your Antigravity IDE and App into a comprehensive developer command center: track workspace costs per-project, benchmark multi-project rankings, and monitor live agent thinking phases directly from your Windows desktop with zero distraction.

---

## ✨ Killer Features

### 🪟 1. Windows Desktop Floating Capsule & Obsidian Micro-HUD
- **Always-on-Top Desktop Pill**: Stays smoothly rendered above all windows even when Antigravity is minimized, perfectly synced with Antigravity's open/close lifecycle.
- **One-Click Modern Micro-HUD Popover**: Click the capsule once to pop over a sleek, dark obsidian micro-HUD. Features a high-contrast 5-Hour quota percentage, a smooth rounded capsule pill progress bar, active AI model display, and live agent status.
- **Dynamic 5-Hour Quota Health Warning**: The logo halo and micro-HUD automatically shift colors as your 5h quota depletes:
  - 🟢 **Healthy (`>= 70%`)**: Vivid Emerald Green
  - 🟡 **Caution (`50% - 69%`)**: Golden Amber
  - 🟠 **Warning (`20% - 49%`)**: Coral Orange
  - 🔴 **Critical (`< 20%`)**: Vivid Red
- **Edge-Docking Handle**: Drag the capsule to any screen edge to auto-collapse into a subtle, low-profile breathing tab.

### 📁 2. Single-Project Deep Dive Analytics (`This Project`)
- **Automatic Workspace Detection**: Identifies the currently active workspace/project automatically.
- **Granular Token Breakdown**: Real-time per-request daily usage ledger detailing Uncached Input, Cache Read, Output tokens, and estimated cost.
- **Active Development Days**: Track project velocity and active coding days without manual logging.

### 🏆 3. All-Projects Leaderboard & Efficiency Ranking (`All Projects`)
- **Global Workspace Benchmark**: Compare all your local coding projects in a unified, sortable leaderboard.
- **Multi-Dimensional Metrics**: Sort and analyze projects by Total Tokens, Today's Tokens, Active Days, and Cache Hit Rate to spot resource-intensive repositories and optimize prompt caching.

### 📅 4. Activity Calendar Heatmap & Model Breakdown (`Activity & Usage`)
- **GitHub-Style Contribution Heatmap**: Visualizes your daily AI coding intensity across the entire year.
- **Model-by-Model Breakdown**: Detailed bar charts and percentage matrices across Gemini Flash, Gemini Pro, Claude Sonnet, and custom models.
- **2×4 Metric Matrix**: Instant summary covering Today, This Week, This Month, and All-Time consumption.

### 💱 5. Multi-Currency Instant Switcher
- **Native Malaysian Ringgit (MYR - RM) Default**: Tailored for regional developers, with real-time conversion rates.
- **Global Currency Support**: One-click switching between **USD ($)**, **CNY (¥)**, **EUR (€)**, **HKD (HK$)**, **TWD (NT$)**, **JPY (JP¥)**, and **GBP (£)** with persistent preference memory.

### 🛡️ 6. 128MB Memory Budget & 100% Offline SQLite Ledger
- **Hardened Memory Architecture**: 128MB heap memory budget completely eliminates the 8MB out-of-memory truncation bugs during massive agent sessions.
- **Local SQLite Persistence (`usage-v1`)**: Every single token and request is securely saved locally. Your historical statistics stay intact even if you clear or delete chat sessions.
- **One-Click JSON Export**: Backup your complete token ledger anytime with zero cloud dependency.

### 🔄 7. In-App Seamless Self-Healing Updates
- **One-Click Update Checker**: Check for verified releases directly from the plugin menu.
- **Zero-Friction Hot Reload**: Downloads, validates SHA256 integrity, backs up runtime data, and hot-reloads the floating bar without manual file copying.

---

## 🚀 Installation Options

### Option 1: Remote One-Line Install (Fastest)
```powershell
irm https://raw.githubusercontent.com/WilChew/antigravity-corner/main/install.ps1 | iex
```

### Option 2: Clone & Local Setup
```powershell
git clone https://github.com/WilChew/antigravity-corner.git antigravity-corner
cd antigravity-corner
.\install.ps1
```

### Option 3: Linux / macOS (Bash)
```bash
git clone https://github.com/WilChew/antigravity-corner.git antigravity-corner
cd antigravity-corner
chmod +x install.sh
./install.sh
```

---

## 🖱️ Controls & Desktop Shortcuts

| Action | Result |
| :--- | :--- |
| **Left Click Capsule** | Toggle the sleek 5-Hour Quota Micro-HUD popover |
| **Left Click & Drag** | Move floating capsule anywhere across multiple monitors |
| **Drag to Screen Edge** | Auto-collapse into a minimal edge-docking handle tab |
| **Click Dock Tab** | Expand capsule back to normal size |
| **Right Click Tray Icon** | Access Windows system tray menu (Toggle, Dock, Settings, Exit) |

---

## ❓ FAQ

<details>
<summary><b>How do I monitor my Google Antigravity 5-hour quota in real time?</b></summary>

Once installed, **Antigravity Corner** launches a lightweight always-on-top desktop pill synced with Antigravity. Click the capsule once to open the Micro-HUD popover and view your live 5-hour quota percentage, progress bar, active model, and agent status. The halo ring shifts from Green (`>=70%`) to Amber (`50-69%`), Orange (`20-49%`), and Red (`<20%`).
</details>

<details>
<summary><b>How can I check Antigravity token usage and cost per project?</b></summary>

Open the **This Project** tab inside Antigravity to inspect granular per-request token consumption (Uncached Input, Cache Read, Output) and estimated costs for your active workspace, or open **All Projects** to compare repositories in a sortable efficiency leaderboard.
</details>

<details>
<summary><b>Does it fix the 8MB memory limit / truncation crash on long agent sessions?</b></summary>

Yes. Antigravity Corner allocates a dedicated **128MB heap memory budget** and persists usage records into a local **SQLite ledger (`usage-v1`)**, preventing out-of-memory truncation during heavy multi-subagent runs.
</details>

<details>
<summary><b>Is any usage data sent to external servers?</b></summary>

No. All token parsing, cost calculation, and SQLite storage run **100% locally and offline** on your machine.
</details>

---

## 📄 License

Distributed under the [MIT License](LICENSE). 100% open-source, private, and local-first.
