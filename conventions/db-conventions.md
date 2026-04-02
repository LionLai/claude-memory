# 資料庫與資料結構規範（通用，不限定 Supabase）

## 命名規則
- 表格名稱：**snake_case 複數**（`users`、`course_enrollments`、`group_members`）
- 欄位名稱：**snake_case**（`created_at`、`user_id`、`display_name`）
- 關聯表命名：`<主體>_<關聯體>` 依語意排列（`user_roles`、`course_tags`）
- 外鍵欄位：`<被參照表單數>_id`（`user_id`、`course_id`）

## 主鍵策略
- 依使用需求選擇，在專案 CLAUDE.md 中明確指定：
  - **UUID**：適合需要跨系統同步、前端預生成 ID、避免洩漏資料量的場景
  - **自增整數（bigint）**：適合純內部使用、排序需求高、效能敏感的場景
- 不論選擇哪種，主鍵欄位統一命名為 `id`

## 必備欄位
- 每張表必須包含 `created_at`（`timestamptz`，預設 `now()`）
- 有修改需求的表必須包含 `updated_at`（`timestamptz`，透過 DB trigger 自動更新）
- 刪除策略（軟刪除 `deleted_at` 或硬刪除）由各專案 CLAUDE.md 指定

## 資料型別偏好
- 時間一律用 `timestamptz`（帶時區），禁止用 `timestamp`
- 字串預設用 `text`，僅在需要嚴格長度限制時才用 `varchar(n)`
- 布林值用 `boolean`，不用 `integer` 0/1 替代
- 金額用 `integer`（儲存最小單位，如分/cents），不用 `float` 或 `decimal`
- 列舉值優先用 Postgres `enum` type；選項可能頻繁增減時改用 `text` + check constraint

## 外鍵與關聯
- 外鍵必須顯式宣告 `REFERENCES`，不允許只靠應用層維護關聯
- `ON DELETE` 預設行為：
  - **CASCADE**：子記錄隨父記錄刪除（如：使用者刪除 → 刪除其草稿）
  - **SET NULL**：父記錄刪除但子記錄需保留（如：作者刪除 → 文章保留，author_id 設 null）
  - **RESTRICT**：禁止刪除仍被參照的記錄（如：有學員的課程不允許刪除）
- 每個外鍵選擇哪種行為，必須在 migration 中明確寫出並加註原因

## 索引策略
- 所有外鍵欄位必須建立索引（Postgres 不會自動建）
- 頻繁出現在 `WHERE` / `ORDER BY` 的欄位應建立索引
- 複合索引的欄位順序依「選擇性高 → 低」排列
- 唯一性約束用 `UNIQUE` index 而非應用層檢查

## Migration 流程
- Migration 檔案存入 `/supabase/migrations`（Supabase 專案）或 `/migrations`（其他資料庫）
- Migration 描述用 snake_case（如 `create_users_table`、`add_course_status_column`）
- 每個 migration 必須可逆（包含對應的 rollback 邏輯）
- 權限政策（如 RLS）隨 migration 一起建立，不要事後手動補

## Supabase 專用模式（僅適用於 Supabase 專案）
- 使用者擴展：建立 `public.profiles` 表，以 `id` 外鍵參照 `auth.users(id)`，`ON DELETE CASCADE`
- 透過 DB trigger 在 `auth.users` 新增時自動建立對應 `profiles` 記錄
- 所有業務資料建在 `public` schema，不動 `auth` schema
- RLS 政策命名格式：`<表名>_<操作>_<角色>`（如 `courses_select_authenticated`）
