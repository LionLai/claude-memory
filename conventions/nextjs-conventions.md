# Next.js 15 開發慣例

## 路由與檔案結構
- 使用 App Router，路由定義在 `/src/app` 下
- 每個路由群組至少包含 `page.tsx` 和 `layout.tsx`
- 關鍵頁面必須加 `loading.tsx`（骨架屏）和 `error.tsx`（錯誤邊界）

## Server Actions vs API Route
- **用 Server Actions**：表單提交、單一資源 CRUD、不需要被外部呼叫的操作
- **用 API Route**：需要被外部服務呼叫的端點、webhook、需要自訂 HTTP 狀態碼或 headers 的場景

## 元件慣例
- React 元件使用 functional component + hooks，不用 class component
- 優先使用 Server Components，只在需要互動時才用 `'use client'`
- Server Actions 拋出錯誤時使用自訂 Error class，前端用 `useActionState` 處理

## 效能
- 圖片一律使用 `next/image`，禁止裸 `<img>` 標籤
- 大型元件或非首屏內容使用 `dynamic(() => import(...))` 做 code splitting
- 預設使用 ISR（`revalidate`），純靜態頁面才用 SSG
- 頻繁變動的資料（使用者狀態、即時通知）使用 CSR 或 Server Actions，不快取

## 環境變數
- 公開變數前綴 `NEXT_PUBLIC_`，私有變數不加前綴
