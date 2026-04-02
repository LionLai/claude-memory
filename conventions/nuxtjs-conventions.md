# Nuxt.js 3 開發慣例

## 路由與檔案結構
- 使用檔案系統路由，頁面定義在 `/src/pages` 下
- Layout 定義在 `/src/layouts`，預設 layout 為 `default.vue`
- 元件放 `/src/components`（自動導入，不需手動 import）
- Composables 放 `/src/composables`（自動導入）

## 資料取得
- 使用 `useFetch` 或 `useAsyncData` 取得伺服器端資料，禁止在 setup 中直接用 `fetch`
- 需要僅在客戶端執行的取得，使用 `useFetch` 搭配 `lazy: true` 或 `server: false`
- API 路由定義在 `/src/server/api`，使用 Nitro 引擎

## 元件慣例
- 使用 `<script setup lang="ts">` 語法
- 響應式資料用 `ref` / `reactive`，計算屬性用 `computed`
- Props 使用 `defineProps<T>()` 搭配 TypeScript 型別定義
- Emit 使用 `defineEmits<T>()`

## 效能
- 圖片使用 `<NuxtImg>` 或 `<NuxtPicture>`，禁止裸 `<img>` 標籤
- 非首屏元件使用 `<LazyComponentName>` 前綴自動做 code splitting
- 預設使用 SSR；純靜態頁面在 `nuxt.config.ts` 中設定 `prerender`

## 環境變數
- 公開變數放 `runtimeConfig.public`，私有變數放 `runtimeConfig`
- 透過 `useRuntimeConfig()` 取用，不直接讀 `process.env`
