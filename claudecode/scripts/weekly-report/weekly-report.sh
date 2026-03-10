#!/usr/bin/env bash
# =============================================================================
# weekly-report.sh - デイリーノートから週次レポートを自動生成
# =============================================================================
# 使い方: ./weekly-report.sh [日付(その週のどこか)]
#   引数なしの場合は今週のレポートを生成
#   例: ./weekly-report.sh 2026-02-23  → 2/23が含まれる週のレポート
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

# --- スクリプトのディレクトリ ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OBSIDIAN_DIR="$(cd "$SCRIPT_DIR/../obsidian-daily-notes" && pwd)"

# --- ボールト設定を読み込む ---
CONFIG_FILE="$OBSIDIAN_DIR/.vault-config"
if [ ! -f "$CONFIG_FILE" ]; then
    error "設定ファイルが見つかりません。先に obsidian-daily-notes/setup.sh を実行してください。"
fi
source "$CONFIG_FILE"

DAILY_DIR="$VAULT_PATH/DailyNotes"
WEEKLY_DIR="$VAULT_PATH/WeeklyReview"
mkdir -p "$WEEKLY_DIR"

# --- 対象日を決定 ---
if [ $# -ge 1 ]; then
    TARGET_DATE="$1"
else
    TARGET_DATE=$(date +%Y-%m-%d)
fi

# --- その週の月曜〜日曜を計算 ---
DOW=$(date -d "$TARGET_DATE" +%u)  # 1=月曜, 7=日曜
MON_OFFSET=$(( DOW - 1 ))
SUN_OFFSET=$(( 7 - DOW ))

MONDAY=$(date -d "$TARGET_DATE - $MON_OFFSET days" +%Y-%m-%d)
SUNDAY=$(date -d "$TARGET_DATE + $SUN_OFFSET days" +%Y-%m-%d)
WEEK_NUM=$(date -d "$MONDAY" +%V)

DAYS_JP=("月" "火" "水" "木" "金" "土" "日")

info "対象期間: $MONDAY（月）〜 $SUNDAY（日）  第${WEEK_NUM}週"

# --- 各日のデイリーノートを解析 ---
TOTAL_DONE=0
TOTAL_TODO=0
TABLE_ROWS=""
ALL_DONE_TASKS=""
ALL_TODO_TASKS=""
FOUND_DAYS=0

for i in $(seq 0 6); do
    DAY_DATE=$(date -d "$MONDAY + $i days" +%Y-%m-%d)
    DAY_JP="${DAYS_JP[$i]}"
    DAILY_FILE="$DAILY_DIR/$DAY_DATE.md"

    if [ -f "$DAILY_FILE" ]; then
        FOUND_DAYS=$((FOUND_DAYS + 1))

        # 完了タスク [x] をカウント・収集
        DONE_TASKS=$(grep '\- \[x\]' "$DAILY_FILE" 2>/dev/null | sed 's/- \[x\] //' || true)
        if [ -n "$DONE_TASKS" ]; then
            DONE_COUNT=$(echo "$DONE_TASKS" | wc -l | tr -d ' ')
        else
            DONE_COUNT=0
        fi

        # 未完了タスク [ ] をカウント・収集（空のチェックボックスは除外）
        TODO_TASKS=$(grep '\- \[ \]' "$DAILY_FILE" 2>/dev/null | grep -v '^\- \[ \] *$' | sed 's/- \[ \] //' || true)
        if [ -n "$TODO_TASKS" ]; then
            TODO_COUNT=$(echo "$TODO_TASKS" | wc -l | tr -d ' ')
        else
            TODO_COUNT=0
        fi

        TOTAL_DONE=$((TOTAL_DONE + DONE_COUNT))
        TOTAL_TODO=$((TOTAL_TODO + TODO_COUNT))

        TABLE_ROWS="${TABLE_ROWS}| ${DAY_DATE}（${DAY_JP}） | ${DONE_COUNT} | ${TODO_COUNT} |\n"

        if [ -n "$DONE_TASKS" ]; then
            ALL_DONE_TASKS="${ALL_DONE_TASKS}\n#### ${DAY_DATE}（${DAY_JP}）\n"
            while IFS= read -r task; do
                ALL_DONE_TASKS="${ALL_DONE_TASKS}- [x] ${task}\n"
            done <<< "$DONE_TASKS"
        fi

        if [ -n "$TODO_TASKS" ]; then
            ALL_TODO_TASKS="${ALL_TODO_TASKS}\n#### ${DAY_DATE}（${DAY_JP}）\n"
            while IFS= read -r task; do
                ALL_TODO_TASKS="${ALL_TODO_TASKS}- [ ] ${task}\n"
            done <<< "$TODO_TASKS"
        fi
    else
        TABLE_ROWS="${TABLE_ROWS}| ${DAY_DATE}（${DAY_JP}） | - | - |\n"
    fi
done

if [ "$FOUND_DAYS" -eq 0 ]; then
    warn "この週のデイリーノートが見つかりません。"
fi

# --- 週次レポートを生成 ---
OUTPUT_FILE="$WEEKLY_DIR/week-${WEEK_NUM}-${MONDAY}.md"

cat > "$OUTPUT_FILE" <<EOF
---
date: "${MONDAY}"
week: "${WEEK_NUM}"
tags: [weekly-review]
---

# 週次レポート: ${MONDAY} 〜 ${SUNDAY}（第${WEEK_NUM}週）

## サマリー

| 日付 | 完了 | 未完了 |
|------|------|--------|
$(echo -e "$TABLE_ROWS")| **合計** | **${TOTAL_DONE}** | **${TOTAL_TODO}** |

## 完了したタスク
$(if [ -n "$ALL_DONE_TASKS" ]; then echo -e "$ALL_DONE_TASKS"; else echo "（なし）"; fi)

## 未完了のタスク
$(if [ -n "$ALL_TODO_TASKS" ]; then echo -e "$ALL_TODO_TASKS"; else echo "（なし）"; fi)

## 振り返り

### 今週の成果
-

### うまくいったこと
-

### 改善したいこと
-

## 来週の目標

### 最優先
- [ ]

### できれば
- [ ]
EOF

info "週次レポートを作成しました！"
echo ""
echo "  ファイル: $OUTPUT_FILE"
echo "  対象期間: $MONDAY 〜 $SUNDAY"
echo "  デイリーノート: ${FOUND_DAYS}日分"
echo "  完了タスク: ${TOTAL_DONE}件 / 未完了: ${TOTAL_TODO}件"
