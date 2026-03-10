#!/usr/bin/env bash
# =============================================================================
# commit-and-push.sh - 変更をコミットしてプッシュする
# =============================================================================
# 使い方:
#   ./commit-and-push/commit-and-push.sh                  # 対話的にメッセージ入力
#   ./commit-and-push/commit-and-push.sh "コミットメッセージ"  # メッセージ指定
# =============================================================================
set -euo pipefail

# --- 色定義 ---
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()  { echo -e "${GREEN}[INFO]${NC} $1"; }
warn()  { echo -e "${YELLOW}[WARN]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# --- リポジトリのルートに移動 ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$ROOT_DIR"

# --- 変更があるか確認 ---
if git diff --quiet && git diff --cached --quiet && [ -z "$(git ls-files --others --exclude-standard)" ]; then
    info "コミットする変更がありません。"
    exit 0
fi

# --- 変更内容を表示 ---
echo ""
echo "=== 変更ファイル ==="
git status --short
echo ""

# --- コミットメッセージ ---
if [ $# -ge 1 ]; then
    MESSAGE="$1"
else
    read -rp "コミットメッセージ: " MESSAGE
    if [ -z "$MESSAGE" ]; then
        error "コミットメッセージが空です。"
    fi
fi

# --- 確認 ---
echo ""
echo "  メッセージ: $MESSAGE"
echo "  ブランチ:   $(git branch --show-current)"
echo ""
read -rp "コミット＆プッシュしますか？ (y/N): " CONFIRM
if [[ ! "$CONFIRM" =~ ^[yY]$ ]]; then
    info "キャンセルしました。"
    exit 0
fi

# --- コミット＆プッシュ ---
git add -A
git commit -m "$MESSAGE"
git push

echo ""
info "コミット＆プッシュ完了！"
