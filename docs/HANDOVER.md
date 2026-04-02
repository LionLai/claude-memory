# Session 交接文件

> 來源：Claude.ai 對話 session
> 日期：2025-04-02
> 目的：將記憶系統的設計脈絡交接給 Claude Code 繼續維護

## 背景

Lion 是講師兼創業者，獨立開發多個 AI-powered SaaS 產品（短影音訓練營系統、AIDEN、Knowledge Cosmos、AI-era SEO 平台），使用 Claude Code 作為主要開發工具。此 session 的目標是建立一套完善的 Claude Code 記憶系統，避免開發過程中丟失開發記憶。

## 設計過程與決策紀錄

### 1. 初版全域 CLAUDE.md（~55 行）
- 建立身份背景、語言規則、行為風格、技術棧、程式碼慣例、Git 工作流、開發節奏
- Lion 選擇了：全繁體中文（含註解）、Conventional Commits 英文、PascalCase 元件命名
- 行為風格：先說計劃再動手、主動指出風險、提供多種方案

### 2. 加入專案目錄結構
- Lion 建議所有專案統一 `/docs` 放文件、`/src` 放程式碼
- 不論前後端或 console 程式都在 `/src` 下細分資料夾
- 定義了四種專案類型的子目錄結構：全端 Web、純後端、CLI、AI Agent

### 3. 四角度審查（前端、後端、UI 設計、系統架構）
- 辨識出 16 項缺口
- Lion 選擇全部加入前端和後端的項目（1-8），加上設計系統基底（9）、環境分層+快取（13-14）、安全性+監控（15-16）
- 具體選擇：後台用 shadcn/ui、前台依專案決定；監控工具待定；PascalCase 元件命名

### 4. 資料庫架構師視角補充
- 辨識出 8 項缺口（命名、主鍵、必備欄位、軟刪除、型別、外鍵、索引、Supabase 模式）
- Lion 全選加入，但指出不一定都用 Supabase
- 關鍵決策：主鍵策略依需求選擇（不寫死）、刪除策略由各專案決定
- 結構改為「通用規則 + Supabase 專用補充」

### 5. 拆分模組化
- 資料庫規範率先拆為獨立檔案 `db-conventions.md`，主檔案用 @import 引入
- 後續評估建議再拆：Next.js 慣例 + 安全性/API
- Lion 提到也會使用 Nuxt.js → 觸發重大架構調整

### 6. 框架無關化重構
- 將 Next.js 特定規則全部移出全域 CLAUDE.md
- 建立獨立的 `nextjs-conventions.md` 和 `nuxtjs-conventions.md`
- 全域只保留框架無關的通用規則
- 技術棧偏好更新：Next.js 15 或 Nuxt.js 3 依專案選型
- 狀態管理更新：Zustand（React）/ Pinia（Vue）

### 7. 專案記憶系統設計
- 定義三份文件的分工：CLAUDE.md（操作手冊）、SPEC.md（產品規格書）、PROGRESS.md（施工日誌）
- 定義 Claude 的四項職責：session 開始讀取、過程中提醒記錄決策、結束前提醒更新、發現過時主動指出
- 建立三份樣板，放置於 `~/.claude/templates/`

### 8. GitHub 化與一鍵安裝
- 建立完整 repo 結構，含 install.sh（支援 curl 遠端 + 本地執行）和 new-project.sh（互動式框架選擇）
- 已發佈至 https://github.com/lionlai/claude-memory

## 目前狀態

### 已完成
- [x] 全域 CLAUDE.md（104 行，框架無關）
- [x] db-conventions.md（51 行）
- [x] security-and-api.md（24 行）
- [x] nextjs-conventions.md（24 行）
- [x] nuxtjs-conventions.md（27 行）
- [x] 三份專案樣板（PROJECT_CLAUDE.md、SPEC.md、PROGRESS.md）
- [x] install.sh 一鍵安裝腳本
- [x] new-project.sh 新專案初始化腳本
- [x] README.md 含架構圖
- [x] 發佈至 GitHub

### 可改進方向
- [ ] install.sh 目前內嵌檔案內容的版本（setup-claude-memory.sh）和從 repo 複製的版本（install.sh）並存，確認 install.sh 是最終版
- [ ] new-project.sh 的 sed 命令在 macOS 和 Linux 的行為不同（`sed -i ''` vs `sed -i`），需做跨平台相容
- [ ] 考慮加入 `update.sh` 腳本，讓已安裝的使用者可以只更新有變動的檔案而不覆蓋全部
- [ ] 考慮加入版本號機制（CHANGELOG.md 或 git tag），方便追蹤規範的演進
- [ ] nuxtjs-conventions.md 的深度不如 nextjs-conventions.md，可補充 middleware、Nitro server routes、state management (Pinia) 等慣例
- [ ] 響應式斷點策略和深色模式目前留給專案層級，可考慮是否值得建立全域預設
- [ ] 可加入 `conventions/testing-conventions.md` 定義測試策略（單元測試、整合測試、E2E 的選型與慣例）
