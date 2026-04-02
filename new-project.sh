#!/bin/bash
# ============================================================
# 新專案快速初始化
#
# 使用方式（在專案根目錄執行）：
#   ~/.claude/new-project.sh
#   ~/.claude/new-project.sh nextjs    # 指定框架
#   ~/.claude/new-project.sh nuxtjs    # 指定框架
# ============================================================

set -e

TEMPLATE_DIR="$HOME/.claude/templates"
FRAMEWORK="${1:-}"

# 顏色
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo ""
echo -e "${CYAN}🚀 Claude Code 專案記憶初始化${NC}"
echo "================================"
echo ""

# 檢查樣板是否存在
if [ ! -d "$TEMPLATE_DIR" ]; then
  echo "❌ 找不到樣板目錄 $TEMPLATE_DIR"
  echo "   請先執行 install.sh 安裝記憶系統"
  exit 1
fi

# 檢查是否已有 CLAUDE.md
if [ -f "CLAUDE.md" ]; then
  echo -e "${YELLOW}⚠️  此目錄已有 CLAUDE.md${NC}"
  read -p "是否覆蓋？(y/N) " confirm
  if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
    echo "已取消。"
    exit 0
  fi
fi

# 選擇框架
if [ -z "$FRAMEWORK" ]; then
  echo "選擇前端框架："
  echo "  1) Next.js 15"
  echo "  2) Nuxt.js 3"
  echo "  3) 非 Web 專案（跳過框架慣例）"
  echo ""
  read -p "請選擇 (1/2/3): " choice
  case $choice in
    1) FRAMEWORK="nextjs" ;;
    2) FRAMEWORK="nuxtjs" ;;
    3) FRAMEWORK="none" ;;
    *) echo "無效選擇"; exit 1 ;;
  esac
fi

# 複製樣板
echo ""
echo "📝 建立 CLAUDE.md..."
cp "$TEMPLATE_DIR/PROJECT_CLAUDE.md" ./CLAUDE.md

# 根據框架選擇替換 @import
case $FRAMEWORK in
  nextjs)
    # 保留 nextjs，移除 nuxtjs 註解行
    sed -i.bak 's|<!-- 或 @~/.claude/nuxtjs-conventions.md -->||' ./CLAUDE.md
    rm -f ./CLAUDE.md.bak
    echo "   ✓ 已引入 Next.js 慣例"
    ;;
  nuxtjs)
    # 替換為 nuxtjs
    sed -i.bak 's|@~/.claude/nextjs-conventions.md|@~/.claude/nuxtjs-conventions.md|' ./CLAUDE.md
    sed -i.bak 's|<!-- 或 @~/.claude/nuxtjs-conventions.md -->||' ./CLAUDE.md
    rm -f ./CLAUDE.md.bak
    echo "   ✓ 已引入 Nuxt.js 慣例"
    ;;
  none)
    # 移除框架相關行
    sed -i.bak '/nextjs-conventions/d' ./CLAUDE.md
    sed -i.bak '/nuxtjs-conventions/d' ./CLAUDE.md
    rm -f ./CLAUDE.md.bak
    echo "   ✓ 已跳過框架慣例"
    ;;
esac

echo "📝 建立 docs/ 目錄..."
mkdir -p docs

echo "📝 建立 SPEC.md..."
cp "$TEMPLATE_DIR/SPEC.md" ./docs/SPEC.md

echo "📝 建立 PROGRESS.md..."
cp "$TEMPLATE_DIR/PROGRESS.md" ./docs/PROGRESS.md

# 完成
echo ""
echo -e "${GREEN}✅ 專案記憶初始化完成！${NC}"
echo ""
echo "已建立："
echo "  ./CLAUDE.md"
echo "  ./docs/SPEC.md"
echo "  ./docs/PROGRESS.md"
echo ""
echo "📌 下一步：打開這三個檔案，把 [方括號] 內容替換成實際資訊"
echo ""
