#!/bin/bash
# 把 Claude Code 的 session 資料（~/.claude/projects）備份到此專案。
#
# 用法：
#   ./copy-sessions.sh                  複製到 <此專案>/projects
#   ./copy-sessions.sh -n               只預覽，不實際複製
#   ./copy-sessions.sh [-n] 來源 目的地   自訂路徑
#
# 同名但內容不同的檔案會被來源版本覆蓋；目的地多出來的檔案不會被刪除。

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

OPTIONS=(-a -v --exclude=.DS_Store)
DRY_RUN=false
if [[ "${1:-}" == "-n" ]]; then
  DRY_RUN=true
  OPTIONS+=(-n)
  shift
fi

SRC="${1:-/Users/jack/.claude/projects}"
DEST="${2:-$PROJECT_DIR/projects}"

if [[ ! -d "$SRC" ]]; then
  echo "錯誤：找不到來源資料夾：$SRC" >&2
  exit 1
fi

echo "來源：$SRC"
echo "目的地：$DEST"

if $DRY_RUN; then
  rsync "${OPTIONS[@]}" -- "$SRC/" "$DEST/"
  echo "以上為預覽，尚未複製任何檔案。"
else
  mkdir -p "$DEST"
  rsync "${OPTIONS[@]}" -- "$SRC/" "$DEST/"
  echo "複製完成。"
fi
