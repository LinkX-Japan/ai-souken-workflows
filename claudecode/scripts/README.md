# Scripts

Claude Code を使って作成した**業務自動化シェルスクリプト集**です。
すべてのスクリプトは bash 環境で動作し、特別なプログラミング知識なしで利用できます。

## スクリプト一覧

| ディレクトリ | 概要 | 主なファイル |
|---|---|---|
| **[daily-task/](daily-task/)** | 毎日のタスクリスト（`.md`）を自動生成する | `daily-task.sh` |
| **[commit-and-push/](commit-and-push/)** | `git add` → `commit` → `push` を1コマンドで実行する | `commit-and-push.sh` |
| **[image-convert/](image-convert/)** | フォルダ内の画像を一括で横幅1200pxにリサイズする | `image-convert.sh` |
| **[obsidian-daily-notes/](obsidian-daily-notes/)** | Obsidian と連携したデイリーノート生成・GitHub Issues 同期 | `daily-task.sh`, `setup.sh`, `sync-to-github.sh` |
| **[weekly-report/](weekly-report/)** | デイリーノートから1週間分のタスクを集計してレポートを生成する | `weekly-report.sh` |

## 必要な環境

- **bash** が使える環境（Git Bash / macOS / Linux）
- 各スクリプトの依存ツールは個別の README を参照

## 使い方

```bash
# 1. 実行権限を付与（初回のみ）
chmod +x <スクリプト名>.sh

# 2. 実行
./<ディレクトリ>/<スクリプト名>.sh
```

詳しい使い方は各ディレクトリの README.md を参照してください。
