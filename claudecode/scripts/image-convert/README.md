# 画像一括変換

指定フォルダ内の画像をまとめてリサイズ（横幅1200px）するスクリプトです。

## これは何？

フォルダ内の画像ファイル（jpg, png, webp など）を一括で横幅1200pxにリサイズします。
変換後のファイルは `output/` サブフォルダに保存されるので、元ファイルは変更されません。

## ファイル構成

```
image-convert/
├── README.md              ← この説明ファイル
└── image-convert.sh       ← 画像一括変換スクリプト（実行するファイル）
```

## セットアップ

このスクリプトを使うには **ImageMagick** が必要です。

### Windows

```bash
# winget を使う場合
winget install ImageMagick.ImageMagick

# または公式サイトからダウンロード
# https://imagemagick.org/script/download.php#windows
```

### macOS

```bash
brew install imagemagick
```

### Linux（Ubuntu / Debian）

```bash
sudo apt install imagemagick
```

### インストール確認

```bash
magick --version
```

バージョン番号が表示されれば OK です。

## 使い方

### 1. 実行権限を付与する（初回のみ）

```bash
chmod +x image-convert/image-convert.sh
```

> `chmod +x` は「このファイルを実行できるようにする」コマンドです。
> 最初の1回だけ実行すれば OK です。

### 2. スクリプトを実行する

```bash
# カレントディレクトリの画像を変換
./image-convert/image-convert.sh

# フォルダを指定して変換
./image-convert/image-convert.sh ./photos
```

### 3. 結果

指定フォルダ内に `output/` フォルダが作られ、リサイズされた画像が保存されます。

## 例

### 実行前

```
photos/
├── photo1.jpg    （横幅 4000px）
├── photo2.png    （横幅 800px）
└── photo3.webp   （横幅 2400px）
```

### 実行

```
$ ./image-convert/image-convert.sh ./photos

[INFO] 3 件の画像が見つかりました。
[INFO] リサイズ完了（4000px → 1200px）: photo1.jpg
[WARN] 横幅 800px（1200px以下）→ そのままコピー: photo2.png
[INFO] リサイズ完了（2400px → 1200px）: photo3.webp

=== 完了 ===
  リサイズ: 2 件
  スキップ: 1 件
  出力先:   ./photos/output
```

### 実行後

```
photos/
├── photo1.jpg          （元ファイル・そのまま）
├── photo2.png          （元ファイル・そのまま）
├── photo3.webp         （元ファイル・そのまま）
└── output/
    ├── photo1.jpg      （横幅 1200px にリサイズ）
    ├── photo2.png      （そのままコピー）
    └── photo3.webp     （横幅 1200px にリサイズ）
```

## 注意点

- **元ファイルは変更しません** — 変換後のファイルは `output/` フォルダに保存されます
- **拡大はしません** — 横幅が1200px以下の画像はそのままコピーされます
- **対応形式** — jpg, jpeg, png, webp, bmp
- **縦横比は維持されます** — 横幅に合わせて縦も自動調整されます

## 用語解説

| 用語 | 意味 |
|------|------|
| ImageMagick | 画像の変換・加工ができるコマンドラインツール。無料で使える |
| リサイズ | 画像の大きさ（解像度）を変えること |
| 縦横比（アスペクト比） | 画像の横と縦の比率。リサイズ時にこれを維持すると歪まない |
| px（ピクセル） | 画像の大きさの単位。画面上の「点」1つ分 |
| `magick` / `convert` | ImageMagick のコマンド名。v7系は `magick`、v6系は `convert` |
