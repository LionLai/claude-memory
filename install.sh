#!/bin/bash
# ============================================================
# Claude Code 記憶系統 — 一鍵安裝
#
# 使用方式：
#   curl -fsSL https://raw.githubusercontent.com/lionlai/claude-memory/main/install.sh | bash
#
# 或先 clone 再安裝：
#   git clone https://github.com/lionlai/claude-memory.git
#   cd claude-memory && ./install.sh
# ============================================================

set -e

CLAUDE_DIR="$HOME/.claude"
TEMPLATE_DIR="$CLAUDE_DIR/templates"
REPO_URL="https://github.com/lionlai/claude-memory"
TMP_DIR=$(mktemp -d)

# 顏色
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo ""
echo "🧠 Claude Code 記憶系統安裝程式"
echo "================================"
echo ""

# ----------------------------------------
# 判斷來源：是從 curl 執行還是本地執行
# ----------------------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}" 2>/dev/null)" && pwd 2>/dev/null || echo "")"

if [ -f "$SCRIPT_DIR/config/CLAUDE.md" ] && [ -d "$SCRIPT_DIR/conventions" ]; then
  # 本地執行（已 clone）
  SOURCE_DIR="$SCRIPT_DIR"
  echo "📁 偵測到本地 repo，從本地安裝..."
else
  # 遠端執行（curl | bash）
  echo "📥 從 GitHub 下載最新版本..."
  if command -v git &> /dev/null; then
    git clone --depth 1 "$REPO_URL.git" "$TMP_DIR/claude-memory" 2>/dev/null
    SOURCE_DIR="$TMP_DIR/claude-memory"
  else
    # 沒有 git，用 curl 下載 zip
    curl -fsSL "$REPO_URL/archive/refs/heads/main.zip" -o "$TMP_DIR/repo.zip"
    unzip -q "$TMP_DIR/repo.zip" -d "$TMP_DIR"
    SOURCE_DIR="$TMP_DIR/claude-memory-main"
  fi
fi

# ----------------------------------------
# 檢查是否已存在
# ----------------------------------------
if [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then
  echo ""
  echo -e "${YELLOW}⚠️  偵測到 $CLAUDE_DIR/CLAUDE.md 已存在${NC}"
  read -p "是否覆蓋所有檔案？(y/N) " confirm
  if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
    echo "已取消安裝。"
    rm -rf "$TMP_DIR"
    exit 0
  fi
  echo ""
fi

# ----------------------------------------
# 安裝檔案
# ----------------------------------------
echo "📁 建立目錄結構..."
mkdir -p "$CLAUDE_DIR"
mkdir -p "$TEMPLATE_DIR"

echo "📝 安裝全域設定..."
cp "$SOURCE_DIR/config/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"

echo "📝 安裝規範檔案..."
cp "$SOURCE_DIR/conventions/db-conventions.md" "$CLAUDE_DIR/db-conventions.md"
cp "$SOURCE_DIR/conventions/security-and-api.md" "$CLAUDE_DIR/security-and-api.md"
cp "$SOURCE_DIR/conventions/nextjs-conventions.md" "$CLAUDE_DIR/nextjs-conventions.md"
cp "$SOURCE_DIR/conventions/nuxtjs-conventions.md" "$CLAUDE_DIR/nuxtjs-conventions.md"

echo "📝 安裝專案樣板..."
cp "$SOURCE_DIR/templates/PROJECT_CLAUDE.md" "$TEMPLATE_DIR/PROJECT_CLAUDE.md"
cp "$SOURCE_DIR/templates/SPEC.md" "$TEMPLATE_DIR/SPEC.md"
cp "$SOURCE_DIR/templates/PROGRESS.md" "$TEMPLATE_DIR/PROGRESS.md"

# 安裝 new-project 快捷指令
if [ -f "$SOURCE_DIR/new-project.sh" ]; then
  cp "$SOURCE_DIR/new-project.sh" "$CLAUDE_DIR/new-project.sh"
  chmod +x "$CLAUDE_DIR/new-project.sh"
fi

# ----------------------------------------
# 清理
# ----------------------------------------
rm -rf "$TMP_DIR"

# ----------------------------------------
# 完成
# ----------------------------------------
echo ""
echo -e "${GREEN}✅ 安裝完成！${NC}"
echo ""
echo "已安裝的檔案："
find "$CLAUDE_DIR" -type f | sort | while read f; do
  echo "  $f"
done
echo ""
echo "📌 驗證：啟動 Claude Code 後輸入 /memory 查看載入狀態"
echo "📌 開新專案：~/.claude/new-project.sh 或手動複製樣板"
echo ""
