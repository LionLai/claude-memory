# [專案名稱]

## 專案概述
- **一句話描述**：[這個專案是什麼、給誰用的]
- **專案類型**：[SaaS / 內容網站 / CLI 工具 / AI Agent]
- **目前階段**：[MVP / Beta / Production]
- **線上網址**：[URL 或「尚未部署」]

## 框架慣例（擇一引入）
@~/.claude/nextjs-conventions.md
<!-- 或 @~/.claude/nuxtjs-conventions.md -->

## 專案文件
@./docs/SPEC.md
@./docs/PROGRESS.md
<!-- 視需要引入其他文件 -->
<!-- @./docs/DATABASE_SCHEMA.md -->
<!-- @./docs/API_DESIGN.md -->

## 資料庫決策（本專案特定）
- **主鍵策略**：[UUID / bigint，說明原因]
- **刪除策略**：[軟刪除（deleted_at）/ 硬刪除，說明原因]
- **額外 schema 規則**：[如有]

## 認證與權限
- **認證方式**：[Supabase Auth / 其他]
- **第三方登入**：[Google OAuth / LINE Login / 無]
- **角色定義**：[例如 admin、instructor、student]
- **權限控制**：[RLS / middleware / 其他]

## 第三方服務
<!-- 列出本專案使用但全域未涵蓋的服務 -->
- **金流**：[Stripe / 綠界 / 無]
- **信件**：[Resend / SendGrid / 無]
- **其他**：[列出]

## 前台 UI 決策
- **元件庫**：[shadcn/ui / 純 Tailwind / 其他]
- **深色模式**：[支援 / 不支援]
- **響應式策略**：[Mobile-first / Desktop-first]
- **動效方案**：[Framer Motion / CSS transition / Vue Transition / 無]

## 監控與日誌（若已選型）
- **錯誤追蹤**：[Sentry / 無，待決定]
- **分析工具**：[Vercel Analytics / Google Analytics / 無]

## 本專案特殊慣例
<!-- 只寫跟全域規則不同或額外補充的部分 -->
<!-- 例如：-->
<!-- - 此專案使用 monorepo，packages 結構為 ... -->
<!-- - 影片上傳走 Vimeo API，流程見 docs/VIDEO_UPLOAD_FLOW.md -->
<!-- - Webhook 端點需驗證 X-Signature header -->

## 關鍵指令
- **安裝依賴**：`[pnpm install / bun install]`
- **啟動開發**：`[pnpm dev / bun dev]`
- **跑測試**：`[pnpm test / bun test]`
- **建置**：`[pnpm build / bun run build]`
- **資料庫 migration**：`[supabase migration new <描述>]`
- **部署**：`[git push 觸發 Vercel 自動部署 / 其他]`
