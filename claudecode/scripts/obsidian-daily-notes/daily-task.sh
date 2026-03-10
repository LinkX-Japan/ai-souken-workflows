#!/usr/bin/env bash
# =============================================================================
# daily-task.sh - デイリーノート自動生成
# =============================================================================
# 使い方: ./daily-task.sh [日付 YYYY-MM-DD]
#   引数なしの場合は今日の日付を使用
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

# --- スクリプトのディレクトリを取得 ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# --- 設定ファイルの読み込み ---
CONFIG_FILE="$SCRIPT_DIR/.vault-config"
if [ ! -f "$CONFIG_FILE" ]; then
    error "設定ファイルが見つかりません。先に setup.sh を実行してください。"
fi
source "$CONFIG_FILE"

if [ ! -d "$VAULT_PATH" ]; then
    error "ボールトが見つかりません: $VAULT_PATH\n  setup.sh を再実行してください。"
fi

# --- 日付の計算（GNU/BSD 両対応） ---
calc_date() {
    local base_date="$1"
    local offset="$2"
    # GNU date（Linux / Git Bash）
    if date --version >/dev/null 2>&1; then
        date -d "$base_date $offset days" +%Y-%m-%d
    else
        # BSD date（macOS）
        date -j -v"${offset}d" -f "%Y-%m-%d" "$base_date" +%Y-%m-%d
    fi
}

get_day_jp() {
    local target_date="$1"
    local day_num
    if date --version >/dev/null 2>&1; then
        day_num=$(date -d "$target_date" +%u)
    else
        day_num=$(date -j -f "%Y-%m-%d" "$target_date" +%u)
    fi
    local days=("" "月" "火" "水" "木" "金" "土" "日")
    echo "${days[$day_num]}"
}

get_week_num() {
    local target_date="$1"
    if date --version >/dev/null 2>&1; then
        date -d "$target_date" +%V
    else
        date -j -f "%Y-%m-%d" "$target_date" +%V
    fi
}

# --- 対象日付を決定 ---
if [ $# -ge 1 ]; then
    TARGET_DATE="$1"
    # フォーマットチェック
    if ! [[ "$TARGET_DATE" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
        error "日付のフォーマットが正しくありません。YYYY-MM-DD で指定してください。"
    fi
else
    TARGET_DATE=$(date +%Y-%m-%d)
fi

# 前日・翌日・曜日を計算
PREV_DATE=$(calc_date "$TARGET_DATE" "-1")
NEXT_DATE=$(calc_date "$TARGET_DATE" "+1")
DAY_JP=$(get_day_jp "$TARGET_DATE")
WEEK_NUM=$(get_week_num "$TARGET_DATE")

# --- 出力先パス ---
OUTPUT_DIR="$VAULT_PATH/DailyNotes"
OUTPUT_FILE="$OUTPUT_DIR/$TARGET_DATE.md"

# --- 既存ファイルの確認 ---
if [ -f "$OUTPUT_FILE" ]; then
    warn "ファイルが既に存在します: $OUTPUT_FILE"
    read -rp "上書きしますか？ (y/N): " CONFIRM
    if [[ ! "$CONFIRM" =~ ^[yY]$ ]]; then
        info "キャンセルしました。"
        exit 0
    fi
fi

# --- 前日の未完了タスクを取得 ---
PREV_FILE="$OUTPUT_DIR/$PREV_DATE.md"
CARRYOVER=""
if [ -f "$PREV_FILE" ]; then
    # 未完了タスク（ - [ ] で始まる行）を抽出
    INCOMPLETE=$(grep -E '^\s*- \[ \]' "$PREV_FILE" 2>/dev/null || true)
    if [ -n "$INCOMPLETE" ]; then
        CARRYOVER="## 前日からの持ち越し\n\n$INCOMPLETE"
        info "前日の未完了タスクを $(echo "$INCOMPLETE" | wc -l | tr -d ' ') 件持ち越します"
    fi
fi

# --- テンプレートからノートを生成 ---
TEMPLATE="$SCRIPT_DIR/templates/daily-note.md"
if [ ! -f "$TEMPLATE" ]; then
    error "テンプレートが見つかりません: $TEMPLATE"
fi

mkdir -p "$OUTPUT_DIR"

# テンプレートの変数を置換
CONTENT=$(cat "$TEMPLATE")
CONTENT="${CONTENT//\{\{DATE\}\}/$TARGET_DATE}"
CONTENT="${CONTENT//\{\{DAY_JP\}\}/$DAY_JP}"
CONTENT="${CONTENT//\{\{PREV_DATE\}\}/$PREV_DATE}"
CONTENT="${CONTENT//\{\{NEXT_DATE\}\}/$NEXT_DATE}"
CONTENT="${CONTENT//\{\{WEEK_NUM\}\}/$WEEK_NUM}"

# 持ち越しタスクの挿入
if [ -n "$CARRYOVER" ]; then
    CONTENT="${CONTENT//\{\{CARRYOVER\}\}/$(echo -e "$CARRYOVER")}"
else
    CONTENT="${CONTENT//\{\{CARRYOVER\}\}/}"
fi

echo "$CONTENT" > "$OUTPUT_FILE"

echo ""
info "デイリーノートを作成しました！"
echo ""
echo "  ファイル: $OUTPUT_FILE"
echo "  日付:     $TARGET_DATE（${DAY_JP}曜日）"
echo ""
echo "Obsidian で開いて使ってください。"
