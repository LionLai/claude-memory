# Claude Memory — 專案 CLAUDE.md

## 專案概述
這是 Lion 的 Claude Code 記憶系統 repo，管理所有全域設定、技術規範、框架慣例和專案樣板。
- **GitHub**：https://github.com/lionlai/claude-memory
- **用途**：一鍵部署 Claude Code 開發記憶到任何新電腦
- **安裝方式**：`curl -fsSL https://raw.githubusercontent.com/lionlai/claude-memory/main/install.sh | bash`

## 檔案架構與職責

### 全域設定（安裝到 ~/.claude/）
- `CLAUDE.md` — 全域偏好：身份、語言、行為風格、技術棧、目錄結構、命名規範、開發節奏
- `conventions/db-conventions.md` — 資料庫規範：命名、主鍵、必備欄位、型別、外鍵、索引、migration、Supabase 專用模式
- `conventions/security-and-api.md` — 安全性與 API：錯誤格式、輸入驗證、認證授權、錯誤訊息安全
- `conventions/nextjs-conventions.md` — Next.js 15 慣例：路由、Server Actions vs API Route、元件、效能、環境變數
- `conventions/nuxtjs-conventions.md` — Nuxt.js 3 慣例：路由、資料取得、元件、效能、環境變數

### 專案樣板（安裝到 ~/.claude/templates/）
- `templates/PROJECT_CLAUDE.md` — 專案 CLAUDE.md 樣板，含框架選擇、資料庫決策、認證、第三方服務、UI 決策
- `templates/SPEC.md` — 產品規格書樣板，含產品定位、功能清單、資料模型、路由、商業模式
- `templates/PROGRESS.md` — 開發進度樣板，含已完成/進行中/待開發、已知問題、決策紀錄

### 腳本
- `install.sh` — 一鍵安裝（支援 curl 遠端執行和本地 clone 後執行），有覆蓋保護
- `new-project.sh` — 新專案初始化，互動式選擇框架（nextjs/nuxtjs/none），自動複製樣板並替換 @import

## 設計原則
1. **全域 CLAUDE.md 控制在 ~100 行**，超過的規則拆成獨立檔案用 @import 引入
2. **框架無關的規則放全域**，框架特定的規則放獨立檔案由專案按需引入
3. **可由專案覆蓋的決策留彈性**（主鍵策略、刪除策略、UI 元件庫、監控工具等標記「由專案 CLAUDE.md 指定」）
4. **三份專案文件分工明確**：CLAUDE.md = 操作手冊、SPEC.md = 產品規格書、PROGRESS.md = 施工日誌

## 修改時的注意事項
- 修改 `CLAUDE.md` 或 `conventions/` 後，`install.sh` 裡不需要同步改動（install.sh 是從檔案複製，不是內嵌內容）
- `install.sh` 和 `README.md` 中的 GitHub URL 已設為 `https://github.com/lionlai/claude-memory`
- `new-project.sh` 用 `sed` 處理框架替換，修改 templates/PROJECT_CLAUDE.md 中的 @import 行時要確保 sed 規則仍能匹配
- 所有文件使用繁體中文
