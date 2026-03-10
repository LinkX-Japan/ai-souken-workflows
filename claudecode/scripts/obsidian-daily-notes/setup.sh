#!/usr/bin/env bash
# =============================================================================
# setup.sh - Obsidian タスク管理ボールトのセットアップ
# =============================================================================
# 使い方: ./setup.sh [ボールトのパス]
#   引数なしの場合はデフォルトパス ~/ObsidianVault/TaskManagement を使用
# =============================================================================
set -euo pipefail

# --- 色定義 ---
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

info()  { echo -e "${GREEN}[INFO]${NC} $1"; }
warn()  { echo -e "${YELLOW}[WARN]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; }

# --- スクリプトのディレクトリを取得（Windows Git Bash 対応） ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# --- ボールトのパスを決定 ---
if [ $# -ge 1 ]; then
    VAULT_PATH="$1"
else
    DEFAULT_PATH="$HOME/ObsidianVault/TaskManagement"
    echo ""
    echo "Obsidian ボールトの保存先を指定してください。"
    echo "  デフォルト: $DEFAULT_PATH"
    echo ""
    read -rp "保存先パス（Enterでデフォルト）: " INPUT_PATH
    VAULT_PATH="${INPUT_PATH:-$DEFAULT_PATH}"
fi

# チルダを展開
VAULT_PATH="${VAULT_PATH/#\~/$HOME}"

# 絶対パスに変換（realpath の代わりに cd && pwd を使用）
if [ -d "$VAULT_PATH" ]; then
    VAULT_PATH="$(cd "$VAULT_PATH" && pwd)"
else
    # 親ディレクトリが存在すれば絶対パス化
    PARENT_DIR="$(dirname "$VAULT_PATH")"
    BASE_NAME="$(basename "$VAULT_PATH")"
    mkdir -p "$PARENT_DIR"
    VAULT_PATH="$(cd "$PARENT_DIR" && pwd)/$BASE_NAME"
fi

echo ""
info "ボールトを作成します: $VAULT_PATH"
echo ""

# --- ディレクトリ構造を作成 ---
mkdir -p "$VAULT_PATH/DailyNotes"
mkdir -p "$VAULT_PATH/WeeklyReview"
mkdir -p "$VAULT_PATH/Templates"
mkdir -p "$VAULT_PATH/Archive"

info "フォルダ構成を作成しました"

# --- テンプレートをコピー ---
cp "$SCRIPT_DIR/templates/daily-note.md" "$VAULT_PATH/Templates/daily-note.md"
cp "$SCRIPT_DIR/templates/weekly-review.md" "$VAULT_PATH/Templates/weekly-review.md"
info "テンプレートをコピーしました"

# --- .vault-config に保存先パスを記録 ---
cat > "$SCRIPT_DIR/.vault-config" <<EOF
# Obsidian Vault 設定（自動生成）
# このファイルは setup.sh によって作成されました
VAULT_PATH="$VAULT_PATH"
EOF
info "設定ファイルを保存しました: $SCRIPT_DIR/.vault-config"

# --- Obsidian 設定フォルダを作成（最低限） ---
OBSIDIAN_DIR="$VAULT_PATH/.obsidian"
mkdir -p "$OBSIDIAN_DIR"

# デイリーノートプラグインの設定
cat > "$OBSIDIAN_DIR/daily-notes.json" <<'EOF'
{
  "folder": "DailyNotes",
  "template": "Templates/daily-note.md",
  "format": "YYYY-MM-DD",
  "autorun": false
}
EOF
info "Obsidian デイリーノート設定を作成しました"

# --- 完了メッセージ ---
echo ""
echo "=========================================="
echo -e "${GREEN} セットアップ完了！${NC}"
echo "=========================================="
echo ""
echo "ボールトの場所: $VAULT_PATH"
echo ""
echo "次のステップ:"
echo "  1. Obsidian を開いて「フォルダをボールトとして開く」を選択"
echo "  2. $VAULT_PATH を指定"
echo "  3. デイリーノートを生成:"
echo "     ./daily-task.sh"
echo ""
echo "詳しくは README.md をご覧ください。"
