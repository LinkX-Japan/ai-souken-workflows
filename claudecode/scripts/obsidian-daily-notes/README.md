# タスク管理自動化 - Obsidian デイリーノート

Obsidian でデイリーノートを自動生成し、タスクを管理するワークフローです。
シェルスクリプトで動くので、特別なプラグインなしで使えます。

## できること

- 毎日のタスクノートをテンプレートから自動生成
- 前日の未完了タスクを自動で持ち越し
- 前後の日付リンクで日付間を簡単に移動
- （オプション）`#github` タグ付きタスクを GitHub Issues に自動登録

## 必要なもの

- **Git Bash** または **bash** が使える環境（Windows / macOS / Linux）
- **Obsidian**（無料） - https://obsidian.md/
- （オプション）**gh CLI** - GitHub 連携を使う場合

## セットアップ

### 1. このリポジトリをクローン

```bash
git clone https://github.com/LinkX-Japan/ai-souken-workflows.git
cd ai-souken-workflows/claudecode/scripts/obsidian-daily-notes
```

### 2. セットアップスクリプトを実行

```bash
./setup.sh
```

対話形式でボールト（保存先フォルダ）の場所を聞かれます。
Enter を押すとデフォルト（`~/ObsidianVault/TaskManagement`）に作成されます。

パスを指定する場合:

```bash
./setup.sh ~/Documents/MyVault
```

### 3. Obsidian でボールトを開く

1. Obsidian を起動
2. 「フォルダをボールトとして開く」を選択
3. セットアップで指定したフォルダを選ぶ

## 使い方

### デイリーノートを生成する

```bash
# 今日のノートを作成
./daily-task.sh

# 特定の日付で作成
./daily-task.sh 2026-02-24
```

生成されるノートには以下が含まれます:

- 日付・曜日
- 前後日へのリンク（`[[2026-02-23]]` / `[[2026-02-25]]`）
- タスク欄（仕事 / 学習 / その他）
- 前日の未完了タスクの自動持ち越し
- 振り返り欄

### GitHub Issues に同期する（オプション）

デイリーノートのタスクに `#github` タグを付けると、GitHub Issues に登録できます。

```markdown
## 今日のタスク

### 仕事
- [ ] READMEを更新する #github
- [ ] テストを書く #github
- [ ] メールを返信する
```

同期コマンド:

```bash
# 今日のタスクを同期
./sync-to-github.sh

# リポジトリを指定
./sync-to-github.sh --repo owner/repo-name
```

`#github` タグが付いたタスクだけが同期されます。

## フォルダ構成

セットアップ後のボールト構成:

```
MyVault/
├── DailyNotes/          # デイリーノート
│   ├── 2026-02-24.md
│   └── 2026-02-25.md
├── WeeklyReview/        # 週次レビュー
├── Templates/           # テンプレート
│   ├── daily-note.md
│   └── weekly-review.md
├── Archive/             # アーカイブ
└── .obsidian/           # Obsidian設定
```

## カスタマイズ

### テンプレートを変更する

`templates/daily-note.md` を編集すると、以降生成されるノートに反映されます。
使える変数:

| 変数 | 内容 | 例 |
|------|------|----|
| `{{DATE}}` | 日付 | 2026-02-24 |
| `{{DAY_JP}}` | 曜日 | 火 |
| `{{PREV_DATE}}` | 前日 | 2026-02-23 |
| `{{NEXT_DATE}}` | 翌日 | 2026-02-25 |
| `{{WEEK_NUM}}` | 週番号 | 09 |
| `{{CARRYOVER}}` | 持ち越しタスク | （自動挿入） |

### タスクカテゴリを変更する

テンプレートの「仕事」「学習」「その他」は自由に変更できます:

```markdown
### プロジェクトA
- [ ]

### 個人開発
- [ ]
```

## トラブルシューティング

### `permission denied` と表示される

```bash
chmod +x setup.sh daily-task.sh sync-to-github.sh
```

### 日本語が文字化けする

Git Bash の設定で文字コードを UTF-8 にしてください:
Options > Text > Character set > UTF-8

### `setup.sh を先に実行してください` と表示される

`setup.sh` を実行してボールトを作成してください。
設定は `.vault-config` ファイルに保存されます。
