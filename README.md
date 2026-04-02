# 🧠 Claude Code 記憶系統

讓 Claude Code 在每個專案、每次 session 都能延續開發記憶的設定檔集合。

## 一鍵安裝

```bash
curl -fsSL https://raw.githubusercontent.com/lionlai/claude-memory/main/install.sh | bash
```

或者 clone 後安裝：

```bash
git clone https://github.com/lionlai/claude-memory.git
cd claude-memory && ./install.sh
```

## 安裝後的結構

```
~/.claude/
├── CLAUDE.md                    ← 全域設定（每次啟動自動載入）
├── db-conventions.md            ← 資料庫規範（@import 載入）
├── security-and-api.md          ← 安全性與 API 規範（@import 載入）
├── nextjs-conventions.md        ← Next.js 慣例（專案按需引入）
├── nuxtjs-conventions.md        ← Nuxt.js 慣例（專案按需引入）
├── new-project.sh               ← 新專案初始化腳本
└── templates/
    ├── PROJECT_CLAUDE.md        ← 專案 CLAUDE.md 樣板
    ├── SPEC.md                  ← 產品規格書樣板
    └── PROGRESS.md              ← 開發進度樣板
```

## 開新專案

在專案根目錄執行：

```bash
~/.claude/new-project.sh            # 互動式選擇框架
~/.claude/new-project.sh nextjs     # 直接指定 Next.js
~/.claude/new-project.sh nuxtjs     # 直接指定 Nuxt.js
~/.claude/new-project.sh none       # 非 Web 專案
```

會自動建立：

```
你的專案/
├── CLAUDE.md              ← 已引入對應框架慣例
└── docs/
    ├── SPEC.md            ← 產品規格書（待填寫）
    └── PROGRESS.md        ← 開發進度（待填寫）
```

## 記憶系統運作方式

```
                    ┌─────────────────────────┐
                    │   ~/.claude/CLAUDE.md    │  ← 每次啟動自動載入
                    │   （全域偏好與規則）       │
                    └──────────┬──────────────┘
                               │ @import
                    ┌──────────┴──────────────┐
                    │  db-conventions.md       │
                    │  security-and-api.md     │  ← 全域規範，一起載入
                    └──────────┬──────────────┘
                               │
              ┌────────────────┼────────────────┐
              │                │                │
     ┌────────┴────┐   ┌───────┴────┐   ┌───────┴────┐
     │  專案 A     │   │  專案 B     │   │  專案 C     │
     │  CLAUDE.md  │   │  CLAUDE.md  │   │  CLAUDE.md  │
     │  @nextjs    │   │  @nuxtjs    │   │  @nextjs    │
     │  @SPEC.md   │   │  @SPEC.md   │   │  @SPEC.md   │
     │  @PROGRESS  │   │  @PROGRESS  │   │  @PROGRESS  │
     └─────────────┘   └────────────┘   └────────────┘
```

### 三份文件的分工

| 檔案 | 角色 | 更新時機 |
|------|------|----------|
| `CLAUDE.md` | 專案的操作手冊 | 架構決策變更時 |
| `docs/SPEC.md` | 產品規格書 | 需求變更時 |
| `docs/PROGRESS.md` | 施工日誌 | 每次 session 結束前 |

## 更新記憶系統

修改 repo 內容後，重新執行安裝即可：

```bash
cd claude-memory && git pull && ./install.sh
```

## 自訂

- 修改 `CLAUDE.md` 中的身份、語言、行為風格等全域偏好
- 修改 `conventions/` 下的規範檔以調整技術標準
- 修改 `templates/` 下的樣板以適配你的專案類型
