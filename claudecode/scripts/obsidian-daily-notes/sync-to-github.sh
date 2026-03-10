#!/usr/bin/env bash
# =============================================================================
# sync-to-github.sh - Obsidian タスクを GitHub Issues に同期（オプション）
# =============================================================================
# 使い方: ./sync-to-github.sh [日付 YYYY-MM-DD] [--repo owner/repo]
#   #github タグ付きのタスクを GitHub Issues に登録します
#   gh CLI が必要です: https://cli.github.com/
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

# --- gh CLI の確認 ---
if ! command -v gh >/dev/null 2>&1; then
    echo ""
    echo -e "${RED}[ERROR]${NC} gh（GitHub CLI）がインストールされていません。"
    echo ""
    echo "  インストール方法:"
    echo "    Windows:  winget install GitHub.cli"
    echo "    macOS:    brew install gh"
    echo "    Linux:    https://github.com/cli/cli/blob/trunk/docs/install_linux.md"
    echo ""
    echo "  インストール後に認証:"
    echo "    gh auth login"
    exit 1
fi

# gh の認証確認
if ! gh auth status >/dev/null 2>&1; then
    echo -e "${RED}[ERROR]${NC} gh の認証が必要です。以下を実行してください:"
    echo "    gh auth login"
    exit 1
fi

# --- スクリプトのディレクトリを取得 ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# --- 設定ファイルの読み込み ---
CONFIG_FILE="$SCRIPT_DIR/.vault-config"
if [ ! -f "$CONFIG_FILE" ]; then
    error "設定ファイルが見つかりません。先に setup.sh を実行してください。"
fi
source "$CONFIG_FILE"

# --- 引数の解析 ---
TARGET_DATE=$(date +%Y-%m-%d)
REPO=""

while [ $# -gt 0 ]; do
    case "$1" in
        --repo)
            REPO="$2"
            shift 2
            ;;
        *)
            TARGET_DATE="$1"
            shift
            ;;
    esac
done

# リポジトリが指定されていない場合、現在のリポジトリを使用
if [ -z "$REPO" ]; then
    REPO=$(gh repo view --json nameWithOwner -q '.nameWithOwner' 2>/dev/null || true)
    if [ -z "$REPO" ]; then
        error "リポジトリを指定してください: ./sync-to-github.sh --repo owner/repo"
    fi
fi

# --- 対象ファイルを特定 ---
NOTE_FILE="$VAULT_PATH/DailyNotes/$TARGET_DATE.md"

if [ ! -f "$NOTE_FILE" ]; then
    error "デイリーノートが見つかりません: $NOTE_FILE"
fi

# --- #github タグ付きタスクを抽出 ---
TASKS=$(grep -E '^\s*- \[ \].*#github' "$NOTE_FILE" 2>/dev/null || true)

if [ -z "$TASKS" ]; then
    info "同期対象のタスクがありません（#github タグ付きの未完了タスクが必要です）"
    echo ""
    echo "使い方: デイリーノートのタスクに #github タグを付けてください"
    echo "  例: - [ ] READMEを更新する #github"
    exit 0
fi

TASK_COUNT=$(echo "$TASKS" | wc -l | tr -d ' ')
echo ""
info "同期対象: $TASK_COUNT 件のタスク（リポジトリ: $REPO）"
echo ""
echo "$TASKS" | while IFS= read -r line; do
    echo "  $line"
done
echo ""

read -rp "GitHub Issues に登録しますか？ (y/N): " CONFIRM
if [[ ! "$CONFIRM" =~ ^[yY]$ ]]; then
    info "キャンセルしました。"
    exit 0
fi

# --- タスクを GitHub Issues に登録 ---
CREATED=0
echo "$TASKS" | while IFS= read -r line; do
    # タスクのテキストを抽出（ - [ ] とタグを除去）
    TITLE=$(echo "$line" | sed 's/^\s*- \[ \]\s*//' | sed 's/#github//g' | sed 's/#[a-zA-Z0-9_-]*//g' | sed 's/\s*$//')

    if [ -z "$TITLE" ]; then
        warn "空のタスクをスキップしました"
        continue
    fi

    BODY="Obsidian デイリーノートから同期 ($TARGET_DATE)"

    info "Issue を作成中: $TITLE"
    if gh issue create --repo "$REPO" --title "$TITLE" --body "$BODY" >/dev/null 2>&1; then
        info "作成完了: $TITLE"
        CREATED=$((CREATED + 1))
    else
        warn "作成失敗: $TITLE"
    fi
done

echo ""
info "同期が完了しました！"
echo "  リポジトリ: https://github.com/$REPO/issues"
