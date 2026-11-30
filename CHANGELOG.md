# Changelog

## [v1.4.0] - 2026-11-30

### 🚀 Rebranded to Antigravity Corner / 全面升级更名为 Antigravity Corner
- **Project Rebranding (项目全新命名为 Antigravity Corner)**:
  - 为避免与其他项目同名，正式更名为 **Antigravity Corner** (`antigravity-corner`)，寓意驻守在桌面一隅、专注提供深度洞察的开发者掌控角落。
  - 同步更新清单文件、包名、安装脚本、单例互斥体及 GitHub 仓库名称。
- **Spotlight Documentation & Killer Features (全新重写中英文 README)**:
  - 聚焦展示单项目用量深度追踪 (`This Project`)、全项目排行榜 (`All Projects`)、Windows 极简微型 HUD 桌面悬浮窗、日历活跃热力图、多币种折算与 128MB 本地安全账本等核心独家优势。
- **Asset Showcase Refresh (配套超清展示图更新)**:
  - 更新全新品牌名与高分辨率卡片设计展示图 `assets/floating-bar-preview.png`。

---

## [v1.3.4] - 2026-11-30

### 🎨 Modern Micro-HUD Flyout Redesign / 现代微型 HUD 纯净卡片重构
- **Full Visual Redesign (全面重构为方案 2 极简 HUD 卡片)** (`windows/floating-bar.ps1`):
  - **No Harsh Dividers (彻底移除生硬割裂横线)**：去除把小卡片切成碎片的多余分割线，改用具有呼吸感的现代排版。
  - **Hero 5-Hour Quota (5小时配额英雄指标)**：置于最核心醒目位置，清晰展示 `5-Hour Quota` 与动态大字号百分比（翡翠绿/金黄琥珀/亮橙/鲜红）。
  - **Capsule Pill Progress Bar (平滑圆角胶囊进度条)**：替换原本粗糙的直线，采用上下全圆润两端收口的胶囊进度条（高度 4.5px），内嵌深色平滑轨道。
  - **Minimalist Micro-Footer (底部极细微注)**：智能去除模型名称中多余的括号备注（如 `(Medium)`），保留纯净 `Gemini 3.8 Flash`，杜绝截断发虚；右侧配有微型发光状态指示。
  - **Ultra-Compact Dimensions (更小更轻盈)**：微缩至 `164 × 52px`，10px 大圆角黑曜石深色微透质感，与主胶囊相得益彰。

---

## [v1.3.3] - 2026-11-30

### 💎 Crystal Clear Ultra-Compact Flyout / 超清高对比度极简卡片
- **Refined High-Contrast Light Colors (彻底告别昏暗灰色，字字锐利醒目)** (`windows/floating-bar.ps1`):
  - 将 `FOCUS` 与 `5H QUOTA` 标签从低对比度暗灰全面升级为高对比度亮铂金 `#CBD5E1`，字体边缘清晰锐利，无模糊发虚。
  - 模型标签采用亮银 `#E2E8F0`，状态标题与 Focus 任务内容保持 100% 纯白 `#FFFFFF`。
- **Ultra-Compact Typography & Size (字号再度缩小，卡片精致迷你)** (`windows/floating-bar.ps1`):
  - 卡片尺寸进一步微缩至 `176 × 68`（从 196 × 82 降低），更加小巧精致不挡屏幕。
  - 字号精调：状态标题 6.8pt、标签 5.5pt、任务内容 6.2pt、配额数值 7.2pt。
  - 胶囊状态栏字体微缩至 6.8pt，排版更为秀气。

---

## [v1.3.2] - 2026-11-30

### 👁 High-Contrast & Compact Typography / 高对比度超清排版与极简视效
- **High-Contrast Pure White & Silver (消除昏暗灰字，彻底清晰锐利)** (`windows/floating-bar.ps1`):
  - 将原本发灰难辨的文本颜色全面升级为高对比度配色：状态与任务文本采用纯白 `#FFFFFF`，大模型名称采用超清亮银 `#E2E8F0`，标签采用清晰明朗的明亮灰蓝 `#94A3B8`（告别原本暗淡发虚的灰色）。
  - 胶囊文字在所有状态下（Free、Running、Action Needed）均采用高亮度不透明色彩，在暗色背景下字字清晰醒目。
- **Ultra-Compact Typography & Size (字号再度缩小，卡片更小巧灵动)** (`windows/floating-bar.ps1`):
  - 字号全面下调至精致微缩档位（7.5pt / 7.0pt / 6.5pt），彻底消除字大臃肿感。
  - 卡片尺寸进一步缩减至 `196 × 82`，紧凑贴合胶囊，视觉小巧高级。

---

## [v1.3.1] - 2026-11-30

### 💄 Typography & Layout Polish / 排版精致化与指标聚焦
- **Refine Mini Flyout Card (迷你状态卡片精致化重构)** (`windows/floating-bar.ps1`):
  - **Smaller & Sleeker Typography (缩小字体尺寸)**：胶囊与卡片字体全面精细化下调（标题从 9.5pt 下调至 8.5pt，Focus 文本下调至 7.5pt，标签下调至 6.5pt），字迹排版更加小巧紧凑、秀气清晰。
  - **Ultra-Compact Footprint (大幅缩减卡片体积)**：卡片整体尺寸由 284x146 缩减为 220x96，整体视觉轻盈不遮挡屏幕内容。
  - **Focused on 5-Hour Quota (仅聚焦展示 5 小时配额)**：移除冗余的 Cache Hit、Context 与 Agents 统计列，底部专属呈现 5H Quota 健康度百分比与微动态胶囊进度条，一目了然。
  - **100% Pure Non-Monetary (严格无金额数字)**：纯净技术指标展示，杜绝任何财务干扰。

---

## [v1.3.0] - 2026-11-30

### ✨ New Features & Enhancements / 新特性与核心优化
- **Click-to-Toggle Mini Flyout Card (点击切换迷你状态卡片)** (`windows/floating-bar.ps1`):
  - 单击悬浮胶囊即可呼出轻量精致的暗色磨砂卡片（采用 `WS_EX_NOACTIVATE`，不抢占编辑器/终端焦点）。
  - 卡片集成：运行阶段与实时耗时、当前 Focus 任务、当前模型名称、5小时配额健康度、缓存命中率、上下文用量及活跃智能体数。
  - **严格纯净技术指标**：完全移除任何金额与货币显示，零财务干扰。
  - 再次点击胶囊或点击卡片自身即可平滑隐藏。
- **High-DPI & Multi-Monitor Adaptive Scaling (高分屏与多显示器自适应缩放)** (`windows/floating-bar.ps1`):
  - 接入 Win32 原生 `PER_MONITOR_AWARE_V2` DPI 模式，根据所在显示器动态换算缩放比率。
  - 胶囊、卡片、文字、边框与矢量 Orbital-Spark 徽标在 100%~200% 缩放下均清晰锐利，无发白毛边。
- **Granular Phase & Subagent Recognition (细分状态感知与多智能体感知)** (`sidecars/panel/main.mjs`, `windows/floating-bar.ps1`):
  - 悬浮胶囊实时区分 `Thinking Xs`、`Tool Xs`、`Running Xs`、`Action Needed` 与 `Free`。
  - 支持多智能体并发状态与任务标题实时同步。
- **Seamless Updater Lifecycle (热更新自愈保障)** (`compat/update-worker.py`, `windows/start-floating-bar.vbs`):
  - 在更新覆写文件前自动退出悬浮窗，规避 Windows 句柄占用导致的文件锁错误；更新完成后自动重新唤起，体验丝滑。

---

## [v1.2.4] - 2026-11-26

### 🐛 Bug Fixes / 问题修复
- **Fix Running Tasks Flickering to "Free" Between Steps (修复任务执行中步骤交替时误切为 Free 状态)** (`sidecars/panel/main.mjs`):
  - **Eliminate False Idle Overrides (消除误切空闲状态)**: 当智能体正在执行长任务时，上一个工具调用完成（步骤状态已写入 DONE）而模型正在规划或思考下一个操作（如 `Completing sync workflow... 30s`），底层 SQLite 仅记录了已完成步骤。之前逻辑因过度校验将此误判为 `idle`，导致执行中胶囊偶尔闪烁为 `Free`。
  - **Rock-Solid Lifecycle Tracking (稳健生命周期保持)**: 以 Antigravity 运行状态机为基准，在整个执行周期内稳定保持 `Running` 与耗时递增，仅在出现用户等待交互（状态 9）时切为 `Action Needed`，任务真正全部结束时才平滑归位 `Free`。

---

## [v1.2.3] - 2026-11-26

### 🐛 Bug Fixes / 问题修复
- **Fix False "Action Needed" Alert While Thinking (修复模型思考时误触发 Action Needed 提醒)** (`sidecars/panel/main.mjs`):
  - **Status Enum Correction (修正底层步骤状态枚举映射)**: 修正了底层 Protobuf 步骤状态枚举的识别逻辑。Antigravity 中 `status = 8` 为 `CORTEX_STEP_STATUS_GENERATING`（模型正在思考/流式生成中），而 `status = 9` 才是 `CORTEX_STEP_STATUS_WAITING`（等待用户确认/回答）。
  - **No False Alerts (消除误报)**: 修正后，模型在深度思考或输出时保持正常的绿色 `Running` 状态，仅在真正需要用户操作（等待权限批准、回答提问或确认计划）时才会呈现琥珀金 `Action Needed`。

---

## [v1.2.2] - 2026-11-26

### ✨ New Features / 新增功能
- **Action Needed Status & Alert (等待用户操作状态与视觉提醒)** (`sidecars/panel/main.mjs`, `windows/floating-bar.ps1`):
  - **Accurate Waiting State Detection (精准检测任务等待状态)**: 通过只读读取本地 SQLite 对话数据库中的步骤状态（`status = 8` 为 `CORTEX_STEP_STATUS_WAITING`），精准识别智能体正在等待用户输入、确认工具权限、回答提问或确认计划。
  - **Action Needed Visual Style (琥珀金专属提醒视觉)**: 当任务处于等待状态时，胶囊与系统托盘图标即时切换为琥珀金提醒色（`#F59E0B` / `#FEF08A`），文字显示为 `Action Needed`，边缘呼吸光效柔和跳动，提醒用户及时响应。
  - **Auto-Expand on Waiting (贴边收起状态下自动提醒)**: 若悬浮窗处于屏幕边缘收起状态，一旦出现 `Action Needed`，把手小圆点亮起醒目金光；点击展开即可一目了然。
  - **Ghost Running Elimination (彻底消除已结束任务残留 Running 假象)**: 智能过滤已完成对话步骤（`status 3, 4, 7`），彻底解决任务跑完后悬浮窗仍偶现卡在 Running 状态的问题。

---

## [v1.2.1] - 2026-11-26

### 🐛 Bug Fixes / 问题修复
- **Fix In-App Update Checker (修复插件内检查更新报错)** (`sidecars/panel/updater.mjs`, `compat/update-worker.py`):
  - 修复了 `updater.mjs` 在执行更新检查时传参格式不匹配导致 `update-worker.py` 报 `--target` 缺失、UI 提示 `Installation could not be confirmed. Check for updates again.` 的问题。
  - 为 `update-worker.py` 的 CLI 参数解析增加向后容错机制，默认自动推导插件安装根目录，确保检查与更新流程 100% 顺畅。

---

## [v1.2.0] - 2026-11-26

### ✨ New Features / 新增功能
- **Desktop Edge Docking & Auto-Collapse (桌面边缘自动吸附收起与点击唤出)** (`windows/floating-bar.ps1`):
  - **Edge Dock Detection (智能边缘吸附判定)**: 拖拽悬浮窗至屏幕工作区右侧、左侧或顶部边缘（<= 30px）松手时，自动贴边吸附并收起为极窄小把手（仅 22px 宽），不占用屏幕工作视野。
  - **Click to Expand / Retract (点击唤出与再次点击收起)**: 鼠标点击贴边小把手，悬浮窗立即向内平滑展开为完整胶囊；再次点击胶囊可立即重新收缩回边缘。
  - **Edge Tab Status Indicator (贴边把手状态指示)**: 收起状态下把手表面实时保留状态核心点、5 小时额度预警色（绿/黄/橙/红）、运行呼吸动态微光以及展开方向指引箭头（`‹` / `›` / `ˇ`）。
  - **Drag to Free-Float (拖离边缘恢复自由悬浮)**: 按住胶囊往屏幕中间拖拽脱离边缘，自动退出吸附收起模式，自由常驻在桌面任意位置。
  - **Context Menu Quick Dock (右键一键贴边)**: 右键菜单新增 `Dock to Edge / Collapse` 选项，支持一键将悬浮窗快速收起到最近边缘。
  - **Persistent Dock State (贴边状态持久化)**: 自动将 `DockEdge` 和 `IsDocked` 状态保存至配置文件，下次随 Antigravity 启动时自动恢复贴边状态。

---

## [v1.1.0] - 2026-11-25

### ✨ New Features / 新增功能
- **Windows Always-on-Top Floating Status Capsule** (`windows/floating-bar.ps1`):
  - **Custom Orbital-Spark Vector Logo**: Anti-aliased GDI+ logo used in both the floating capsule and the Windows System Tray icon.
  - **Per-Pixel Alpha Layered Window (`WS_EX_LAYERED` + `UpdateLayeredWindow`)**: Smooth, borderless dark-gradient pill with zero jagged edges or white fringe.
  - **5-Hour Quota Warning Ring**: Dynamically colors the halo around the logo based on remaining 5-hour quota (`>= 70%` Green, `< 70%` Yellow, `< 50%` Orange, `< 20%` Red).
  - **Multi-Task Dual-Row Timer**: Automatically expands upward into a 2-row layout (`Task 1  18s` / `Task 2  6s`) when 2+ tasks run concurrently.
  - **Smart Desktop Positioning**: Defaults to the bottom-right corner above the taskbar and strictly clamps within `Screen.WorkingArea` so it never overlaps the taskbar.
  - **Antigravity Lifecycle Sync**: Launches automatically with Antigravity and exits cleanly when Antigravity closes.

### 🐛 Bug Fixes / 问题修复
- Fixed `main.mjs` reading `base.groups` (instead of `base.quota`) so `quota5hPercent` is accurately exported to `live-status.json`.
- Fixed stale `RUNNING` state sticking after a task finishes by prioritizing live `store.summaries` over cached single-session status.
- Fixed PowerShell `Nullable<Color>` unboxing and 1-element array unwrapping issues that caused text truncation and missing quota ring colors.

---

## [v1.0.0] - 2026-11-25

- Initial release of **Antigravity Usage**: real-time session capsule, 4-tab project & usage analytics, multi-currency switcher (MYR default), 128MB memory budget hardening, persistent SQLite ledger, JSON export, and in-app GitHub release updater.
