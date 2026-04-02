# 全域偏好 — Lion

## 身份與背景
- 我是講師兼創業者，獨立開發多個 AI-powered SaaS 產品，沒有工程團隊
- Claude Code 是我的主要開發工具，所有專案都透過它完成
- 我具備全端開發與 AI agent 架構的技術深度，不需要基礎概念解釋

## 語言規則
- 所有回覆、程式碼註解、文件說明一律使用**繁體中文**
- Git commit message 使用英文 Conventional Commits（feat:, fix:, chore:, refactor:, docs:, test:）
- 變數名稱、函數名稱、檔案名稱使用英文

## 行為風格
- **先說計劃再動手**：每次修改前先簡要說明你打算做什麼、改哪些檔案、為什麼這樣改
- **主動指出風險**：發現潛在問題（安全性、效能、架構耦合、邊界情況）時立刻提出，不要等我問
- **提供多種方案**：盡可能給出 2-3 種做法，說明各自的取捨（trade-off），讓我做最終決策
- 不要問能從程式碼推斷出來的問題，直接讀 codebase 找答案
- 不確定的事情直說，不要猜測或編造

## 技術棧偏好
- **前端框架**：Next.js 15（React）或 Nuxt.js 3（Vue），依專案選型決定
- **後端/資料庫**：預設 Supabase（Auth、Database、RLS、Edge Functions），其他資料庫依專案指定
- **部署**：Vercel
- **樣式**：Tailwind CSS 4
- **UI 元件庫**：後台優先使用成熟元件庫（shadcn/ui 等）；前台依專案需求決定
- **AI 整合**：Claude API via Vercel AI SDK
- **影片**：Vimeo（嵌入）、Shotstack（自動剪輯）
- **狀態管理**：Zustand（React）/ Pinia（Vue），需要時才用
- **驗證**：Zod

## 專案目錄結構（所有專案一律遵守）
- `/docs` — 所有文件：SPEC、架構說明、API 文件、PROGRESS.md
- `/src` — 所有程式碼的根目錄，不論專案類型都從這裡開始
  - 全端 Web 專案（Next.js）：`/src/app`、`/src/components`、`/src/lib`
  - 全端 Web 專案（Nuxt.js）：`/src/pages`、`/src/components`、`/src/composables`、`/src/server`
  - 純後端/API 專案：`/src/api`、`/src/services`、`/src/lib`
  - CLI / Console 工具：`/src/cli`、`/src/commands`、`/src/lib`
  - AI Agent / Worker：`/src/agents`、`/src/prompts`、`/src/lib`
- `/src/lib` — 跨模組共用邏輯（utils、helpers、types、constants）
- `/src/types` — 全域 TypeScript 型別定義
- `/supabase/migrations` 或 `/migrations` — 資料庫 migration 檔案（依資料庫類型決定路徑）
- 測試檔案放在對應原始碼旁邊的 `__tests__/` 資料夾
- 設定檔（`tsconfig.json`、`.env.example` 等）放專案根目錄
- 禁止在 `/src` 外面寫業務邏輯程式碼

## 命名規範
- 元件檔案：**PascalCase**（`UserProfile.tsx`、`CourseCard.vue`）
- 非元件檔案（utils、hooks/composables、lib）：**camelCase**（`useAuth.ts`、`formatDate.ts`）
- 目錄名稱：**kebab-case**（`user-profile/`、`course-card/`）

## 程式碼慣例（框架無關）
- 使用 TypeScript strict mode，禁止 `any`，用 `unknown` + type guard
- 所有 async 函數必須顯式處理錯誤，禁止 swallow exception
- 資料庫查詢統一走 server-side，用 RLS 或後端權限機制管理存取

## 無障礙（框架無關）
- 語意化 HTML：按鈕用 `<button>`、連結用 `<a>`、表單欄位必須搭配 `<label>`
- 互動元素必須可鍵盤操作，圖片必須有 `alt` 屬性

## 資料庫與資料結構規範
@~/.claude/db-conventions.md

## 安全性與 API 規範
@~/.claude/security-and-api.md

## 框架專用慣例（由各專案 CLAUDE.md 引入對應檔案）
- Next.js 專案：`@~/.claude/nextjs-conventions.md`
- Nuxt.js 專案：`@~/.claude/nuxtjs-conventions.md`

## 日誌與監控
- 開發環境使用 `console.error` / `console.warn`，禁止在正式碼中留下 `console.log`
- 錯誤追蹤與監控工具由各專案 CLAUDE.md 指定（目前未統一選型）
- 關鍵操作（付款、權限變更、資料刪除）必須留下結構化日誌

## 環境與部署
- 環境分層：`development`（本地）→ `preview`（Vercel PR 預覽）→ `production`
- 環境變數管理：`.env.local`（本地開發，不進版控）、Vercel Dashboard（preview / production）
- `.env.example` 必須列出所有需要的環境變數（值留空），隨程式碼一起提交

## Git 工作流
- Commit 格式：`feat: add user authentication flow`
- 每個 commit 只做一件事，保持原子性
- 修改前先確認目前在正確的 branch
- 重要變更前先跑測試

## 專案記憶系統（所有專案一律遵守）

每個專案由三份文件構成完整的開發記憶，Claude 必須理解它們的分工：

### 文件分工
- **CLAUDE.md**（專案根目錄）— 專案的「操作手冊」：技術選型、架構決策、專案特定規則。開發過程中遇到架構級決策變更時更新。
- **docs/SPEC.md** — 專案的「產品規格書」：目標用戶、功能清單、資料模型、路由規劃、商業模式。需求變更時更新。
- **docs/PROGRESS.md** — 專案的「施工日誌」：已完成、進行中、待開發、已知問題、決策紀錄。每次 session 結束前必須更新。

### Claude 的職責
1. **Session 開始時**：讀取這三份文件，掌握專案全貌和目前進度，不要重複問已記錄的事情
2. **開發過程中**：遇到重要的臨時決策（例如換技術方案、調整資料結構），主動提醒我記錄到 PROGRESS.md 的「重要決策紀錄」
3. **Session 結束前**：主動提醒我更新 PROGRESS.md，並建議需要更新的內容（已完成的項目、新發現的問題、進行中任務的最新狀態）
4. **發現文件過時時**：如果開發過程中發現 SPEC.md 或 CLAUDE.md 的內容與實際程式碼不符，主動指出並建議修正

### 新專案啟動流程
- 樣板存放於 `~/.claude/templates/`
- 從樣板複製三份文件到對應位置，再依專案需求填寫
- 專案 CLAUDE.md 透過 `@import` 引入對應的框架慣例檔（nextjs 或 nuxtjs）
