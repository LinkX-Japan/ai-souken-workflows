#!/usr/bin/env bash
# daily-task.sh 
set -euo pipefail

# --- 設定 ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TASKS_DIR="$SCRIPT_DIR/output"
TODAY=$(date +%Y-%m-%d)
DAY_OF_WEEK=$(date +%u)
DAYS=("" "月" "火" "水" "木" "金" "土" "日")
DAY_JP="${DAYS[$DAY_OF_WEEK]}"
FORCE=false

# --- オプション解析 ---
while getopts "f" opt; do
    case "$opt" in
        f) FORCE=true ;;
        *) echo "Usage: $0 [-f]" >&2; exit 1 ;;
    esac
done

OUTPUT_FILE="$TASKS_DIR/$TODAY.md"

# --- output/ ディレクトリを作成 ---
mkdir -p "$TASKS_DIR"

# --- 既存ファイルの確認 ---
if [ -f "$OUTPUT_FILE" ]; then
    if [ "$FORCE" = true ]; then
        echo "上書きモード: $OUTPUT_FILE"
    elif [ -t 0 ]; then
        echo "今日のタスクファイルは既に存在します: $OUTPUT_FILE"
        read -rp "上書きしますか？ (y/N): " CONFIRM
        if [[ ! "$CONFIRM" =~ ^[yY]$ ]]; then
            echo "キャンセルしました。"
            exit 0
        fi
    else
        echo "今日のタスクファイルは既に存在します: $OUTPUT_FILE" >&2
        echo "上書きするには -f オプションを使用してください。" >&2
        exit 1
    fi
fi

# --- タスクファイルを生成 ---
cat > "$OUTPUT_FILE" <<EOF
# $TODAY（${DAY_JP}）のタスク

## TODO
- [ ]
- [ ]
- [ ]

## 進行中
-

## 完了
-

## メモ
-
EOF

echo "タスクファイルを作成しました: $OUTPUT_FILE"
