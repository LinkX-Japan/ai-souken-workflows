#!/usr/bin/env bash
# =============================================================================
# image-convert.sh - 画像を一括リサイズする
# =============================================================================
# 使い方:
#   ./image-convert/image-convert.sh              # カレントディレクトリの画像を変換
#   ./image-convert/image-convert.sh ./photos      # 指定フォルダの画像を変換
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

# --- 設定 ---
TARGET_WIDTH=1200
INPUT_DIR="${1:-.}"
OUTPUT_DIR="$INPUT_DIR/output"

# --- 入力フォルダの確認 ---
if [ ! -d "$INPUT_DIR" ]; then
    error "フォルダが見つかりません: $INPUT_DIR"
fi

# --- ImageMagick の確認 ---
if command -v magick &>/dev/null; then
    MAGICK_CMD="magick"
elif command -v convert &>/dev/null; then
    MAGICK_CMD="convert"
    warn "ImageMagick v6 (convert) を使用します。v7 (magick) の利用を推奨します。"
else
    error "ImageMagick がインストールされていません。README.md のセットアップを参照してください。"
fi

# --- 対象画像の収集 ---
shopt -s nullglob nocaseglob
FILES=()
for ext in jpg jpeg png webp bmp; do
    FILES+=("$INPUT_DIR"/*."$ext")
done
shopt -u nullglob nocaseglob

if [ ${#FILES[@]} -eq 0 ]; then
    info "対象画像が見つかりません: $INPUT_DIR"
    exit 0
fi

info "${#FILES[@]} 件の画像が見つかりました。"

# --- output ディレクトリを作成 ---
mkdir -p "$OUTPUT_DIR"

# --- 変換処理 ---
COUNT_CONVERTED=0
COUNT_SKIPPED=0

for FILE in "${FILES[@]}"; do
    FILENAME="$(basename "$FILE")"

    # 画像の横幅を取得
    WIDTH=$($MAGICK_CMD identify -format "%w" "$FILE" 2>/dev/null) || {
        warn "読み取れませんでした（スキップ）: $FILENAME"
        COUNT_SKIPPED=$((COUNT_SKIPPED + 1))
        continue
    }

    if [ "$WIDTH" -le "$TARGET_WIDTH" ]; then
        # 横幅が指定以下の場合はそのままコピー
        cp "$FILE" "$OUTPUT_DIR/$FILENAME"
        warn "横幅 ${WIDTH}px（${TARGET_WIDTH}px以下）→ そのままコピー: $FILENAME"
        COUNT_SKIPPED=$((COUNT_SKIPPED + 1))
    else
        # リサイズして出力
        $MAGICK_CMD "$FILE" -resize "${TARGET_WIDTH}x" "$OUTPUT_DIR/$FILENAME"
        info "リサイズ完了（${WIDTH}px → ${TARGET_WIDTH}px）: $FILENAME"
        COUNT_CONVERTED=$((COUNT_CONVERTED + 1))
    fi
done

# --- 結果表示 ---
echo ""
echo "=== 完了 ==="
echo "  リサイズ: ${COUNT_CONVERTED} 件"
echo "  スキップ: ${COUNT_SKIPPED} 件"
echo "  出力先:   ${OUTPUT_DIR}"
