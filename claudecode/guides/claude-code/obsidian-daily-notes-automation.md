## Obsidianデイリーノート自動化とは？概要

Obsidianデイリーノート自動化は、シェルスクリプトだけで**毎日のタスク管理ノートを自動生成**するワークフローです。Obsidianの無料版とbash環境があれば、特別なプラグインなしで使い始められます。

このワークフローでできることは以下の4つです。

- **デイリーノートの自動生成** — テンプレートから日付・曜日・前後日リンク付きのノートを一発で作成
- **未完了タスクの自動持ち越し** — 前日にやり残したタスクを翌日のノートに自動で引き継ぐ
- **日付リンクによるノート間の移動** — Obsidianの`[[リンク]]`機能で前後の日付をクリック移動
- **GitHub Issuesとの同期（オプション）** — `#github`タグを付けたタスクをGitHub Issuesに自動登録

この記事では、セットアップからデイリーノートの生成、GitHub Issuesへの同期まで、手順を追って解説します。記事の通りに進めれば、すべての機能を使えるようになります。

## Obsidianデイリーノート自動化の全体像

まず、このワークフローがどのような構成で動くのかを把握しましょう。

### スクリプト構成

このワークフローは3つのシェルスクリプトで構成されています。それぞれの役割は以下の通りです。

| スクリプト | 役割 | 実行タイミング |
|---|---|---|
| **setup.sh** | ボールト（保存先フォルダ）の作成とテンプレートの配置 | 初回のみ |
| **daily-task.sh** | テンプレートからデイリーノートを生成 | 毎日（作業開始時） |
| **sync-to-github.sh** | `#github`タグ付きタスクをGitHub Issuesに登録 | 必要なとき（オプション） |

スクリプトの実行順序は「setup.sh → daily-task.sh → sync-to-github.sh」です。setup.shで作成される`.vault-config`ファイルにボールトのパスが記録され、他の2つのスクリプトはこの設定を読み込んで動作します。

![スクリプト構成と実行フロー](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/obsidian-daily-notes/script-flow.png)

### フォルダ構成

setup.shを実行すると、以下のフォルダ構成が自動で作成されます。

```
MyVault/
├── DailyNotes/          ← デイリーノートの保存先
│   ├── 2026-02-24.md
│   └── 2026-02-25.md
├── WeeklyReview/        ← 週次レビュー用
├── Templates/           ← テンプレートファイル
│   ├── daily-note.md
│   └── weekly-review.md
├── Archive/             ← 古いノートの保管場所
└── .obsidian/           ← Obsidianの設定（自動生成）
    └── daily-notes.json
```

各フォルダの役割を簡潔にまとめます。

| フォルダ | 役割 |
|---|---|
| **DailyNotes/** | daily-task.shで生成されるノートの保存先。ファイル名は`YYYY-MM-DD.md`形式 |
| **WeeklyReview/** | 週次レビュー用。1週間のタスク完了状況をまとめる |
| **Templates/** | デイリーノート・週次レビューのテンプレート |
| **Archive/** | 古い月のノートを手動で整理する場所 |
| **.obsidian/** | Obsidianのプラグイン設定が入る |

## Obsidianデイリーノート自動化のセットアップ

ここからは実際に環境を構築していきます。手順通りに進めれば10分ほどで完了します。

### 必要な環境

以下のツールが必要です。事前にインストールしておいてください。

| ツール | 用途 | 入手先 |
|---|---|---|
| **bash環境** | スクリプトの実行 | Git Bash（Windows）/ ターミナル（macOS・Linux） |
| **Obsidian** | ノートの閲覧・編集 | https://obsidian.md/ （無料） |
| **gh CLI** | GitHub Issues連携（オプション） | https://cli.github.com/ |

Windowsの場合は**Git Bash**を使用します。Git for Windowsをインストールすると一緒に入ります。

### リポジトリのクローン

まず、スクリプトが含まれるリポジトリをクローンします。

```bash
git clone https://github.com/LinkX-Japan/ai-souken-workflows.git
cd ai-souken-workflows/claudecode/scripts/obsidian-daily-notes
```

### setup.shの実行

セットアップスクリプトを実行して、Obsidianのボールト（保存先フォルダ）を作成します。

```bash
./setup.sh
```

実行すると、ボールトの保存先を聞かれます。

```
Obsidian ボールトの保存先を指定してください。
  デフォルト: /c/Users/ユーザー名/ObsidianVault/TaskManagement

保存先パス（Enterでデフォルト）:
```

Enterを押すとデフォルトパスに作成されます。任意のパスを指定することもできます。

```bash
# パスを指定する場合
./setup.sh ~/Documents/MyVault
```

セットアップが完了すると以下のメッセージが表示されます。

```
==========================================
 セットアップ完了！
==========================================

ボールトの場所: /c/Users/ユーザー名/ObsidianVault/TaskManagement
```

`permission denied`エラーが出た場合は、先に実行権限を付与してください。

```bash
chmod +x setup.sh daily-task.sh sync-to-github.sh
```

### Obsidianでボールトを開く

セットアップが完了したら、Obsidianでボールトを開きます。

1. Obsidianを起動する
2. 初回起動時は「**フォルダーを保管庫として開く**」が表示されるので、そこから選択する
3. 既に別のボールトを開いている場合は、左下の**保管庫アイコン**（金庫マーク）→「**保管庫を管理...**」→「**保管庫としてフォルダーを開く**」の横の「**開く**」をクリック
4. setup.shで指定したフォルダ（例：`~/ObsidianVault/TaskManagement`）を選ぶ

![obsidian](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/obsidian-daily-notes/obsidian.png)

開くと、左のサイドバーに`DailyNotes`・`Templates`などのフォルダが表示されます。これでセットアップは完了です。

## Obsidianデイリーノートの使い方

セットアップが完了したら、実際にデイリーノートを生成してみましょう。

### デイリーノートの生成

以下のコマンドを実行すると、今日の日付でデイリーノートが作成されます。

```bash
./daily-task.sh
```

特定の日付を指定して作成することもできます。

```bash
./daily-task.sh 2026-02-24
```

実行結果はこのように表示されます。

```
[INFO] デイリーノートを作成しました！

  ファイル: /c/Users/ユーザー名/ObsidianVault/TaskManagement/DailyNotes/2026-02-24.md
  日付:     2026-02-24（火曜日）

Obsidian で開いて使ってください。
```

### 生成されるノートの中身

生成されたデイリーノートをObsidianで開くと、以下のような内容が表示されます。

```markdown
# 2026-02-24（火）

< [[2026-02-23]] | [[2026-02-25]] >

## 今日のタスク

### 仕事
- [ ]

### 学習
- [ ]

### その他
- [ ]

## メモ



## 振り返り

### できたこと
-

### 明日やること
-

### 気づき・学び
-
```

ポイントは以下の3つです。

- **前後日リンク**：`< [[2026-02-23]] | [[2026-02-25]] >`をクリックすると、前日・翌日のノートにジャンプできます
- **タスクカテゴリ**：「仕事」「学習」「その他」の3カテゴリでタスクを整理できます
- **振り返り欄**：その日の成果や気づきを記録する場所です

![DailyNote](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/obsidian-daily-notes/obsidian_note.png)

実際にタスクを書き込んだサンプルを見てみましょう。

```markdown
## 今日のタスク

### 仕事
- [x] チームMTGの議事録を作成する
- [x] PR #42 のレビュー
- [ ] API設計書を更新する #github

### 学習
- [x] Claude Code の基本ガイドを読む
- [ ] Obsidian プラグインを調べる

### その他
- [x] 歯医者の予約
- [ ] 本を返却する
```

完了したタスクは`- [x]`に変更します。Obsidian上ではチェックボックスとして表示されるため、クリックでチェックを付けられます。

### 未完了タスクの自動持ち越し

daily-task.shには、**前日の未完了タスクを自動で持ち越す機能**があります。

たとえば、2月24日に以下の未完了タスクが残っていたとします。

```markdown
- [ ] API設計書を更新する #github
- [ ] 本を返却する
```

翌日の2月25日にdaily-task.shを実行すると、自動的にこれらが持ち越されます。

```
[INFO] 前日の未完了タスクを 2 件持ち越します
[INFO] デイリーノートを作成しました！
```

生成されたノートには「前日からの持ち越し」セクションが追加されます。

```markdown
## 前日からの持ち越し

- [ ] API設計書を更新する #github
- [ ] 本を返却する
```

この機能により、やり残したタスクが自然に翌日に引き継がれるため、対応漏れを防げます。

### テンプレートで使える変数

daily-task.shはテンプレートファイル（`Templates/daily-note.md`）の変数を置換してノートを生成します。使える変数は以下の通りです。

| 変数 | 内容 | 出力例 |
|---|---|---|
| `{{DATE}}` | 日付 | 2026-02-24 |
| `{{DAY_JP}}` | 曜日（日本語） | 火 |
| `{{PREV_DATE}}` | 前日の日付 | 2026-02-23 |
| `{{NEXT_DATE}}` | 翌日の日付 | 2026-02-25 |
| `{{WEEK_NUM}}` | 週番号（ISO） | 09 |
| `{{CARRYOVER}}` | 前日の未完了タスク | （自動挿入） |

## ObsidianタスクのGitHub Issues同期

ここからはオプション機能である**GitHub Issues連携**を解説します。デイリーノートのタスクに`#github`タグを付けると、GitHub Issuesに自動登録できます。

### gh CLIの準備

GitHub Issues連携にはgh CLI（GitHub CLI）が必要です。

**インストール方法：**

| OS | コマンド |
|---|---|
| Windows | `winget install GitHub.cli` |
| macOS | `brew install gh` |
| Linux | [公式ガイド](https://github.com/cli/cli/blob/trunk/docs/install_linux.md)を参照 |

インストール後、認証を実行します。

```bash
gh auth login
```

ブラウザが開くので、GitHubアカウントでログインして認証を完了させてください。

認証が正しくできているかは以下のコマンドで確認できます。

```bash
gh auth status
```

![認証フロー](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/obsidian-daily-notes/ghauthlogin.png)

### #githubタグの使い方

GitHub Issuesに同期したいタスクには、`#github`タグを付けます。タグのないタスクは同期されないため、すべてのタスクがIssueになることはありません。

```markdown
## 今日のタスク

### 仕事
- [ ] READMEを更新する #github        ← Issueに登録される
- [ ] テストを書く #github             ← Issueに登録される
- [ ] メールを返信する                  ← 同期されない（タグなし）
```

このように、GitHub上で管理したいタスクだけを選んで同期できます。

### sync-to-github.shの実行

`#github`タグ付きタスクをGitHub Issuesに登録するには、sync-to-github.shを実行します。

```bash
# 今日のデイリーノートからタスクを同期
./sync-to-github.sh
```

実行すると、同期対象のタスクが一覧表示されます。

```
[INFO] 同期対象: 2 件のタスク（リポジトリ: owner/repo-name）

  - [ ] READMEを更新する #github
  - [ ] テストを書く #github

GitHub Issues に登録しますか？ (y/N):
```

`y`を入力すると、タスクがGitHub Issuesに登録されます。

```
[INFO] Issue を作成中: READMEを更新する
[INFO] 作成完了: READMEを更新する
[INFO] Issue を作成中: テストを書く
[INFO] 作成完了: テストを書く

[INFO] 同期が完了しました！
  リポジトリ: https://github.com/owner/repo-name/issues
```

![GitHub Issues登録](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/obsidian-daily-notes/synctogithub.png)

![GitHub Issues](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/obsidian-daily-notes/githubissues.png)

リポジトリを明示的に指定することもできます。

```bash
./sync-to-github.sh --repo owner/repo-name
```

日付を指定して過去のノートからタスクを同期することも可能です。

```bash
./sync-to-github.sh 2026-02-24 --repo owner/repo-name
```

リポジトリを指定しない場合は、カレントディレクトリのGitリポジトリが自動で使用されます。

## Obsidianデイリーノートのカスタマイズ

テンプレートを編集することで、自分の業務スタイルに合わせたデイリーノートを作れます。

### テンプレートの編集

テンプレートファイルは`templates/daily-note.md`にあります。このファイルを編集すると、以降生成されるすべてのノートに反映されます。

たとえば、朝の習慣チェックリストを追加したい場合は以下のようにします。

```markdown
# {{DATE}}（{{DAY_JP}}）

< [[{{PREV_DATE}}]] | [[{{NEXT_DATE}}]] >

## 朝のルーティン
- [ ] 水を飲む
- [ ] 10分間ストレッチ
- [ ] 今日のタスクを確認する

## 今日のタスク

### 仕事
- [ ]

### 学習
- [ ]
```

### カテゴリの変更

デフォルトのタスクカテゴリは「仕事」「学習」「その他」ですが、自由に変更できます。

```markdown
## 今日のタスク

### プロジェクトA
- [ ]

### プロジェクトB
- [ ]

### 個人開発
- [ ]

### 事務作業
- [ ]
```

プロジェクトごとにカテゴリを分けたり、優先度で分類したりと、自分の働き方に合わせて調整してください。

## Obsidianデイリーノート自動化のトラブルシューティング

つまずきやすいポイントと対処法をまとめます。

| エラー・症状 | 原因 | 対処法 |
|---|---|---|
| `permission denied` | スクリプトに実行権限がない | `chmod +x setup.sh daily-task.sh sync-to-github.sh` |
| 日本語が文字化けする | Git Bashの文字コード設定 | Options > Text > Character set > **UTF-8** に変更 |
| `setup.sh を先に実行してください` | `.vault-config`がない | `./setup.sh`を実行してボールトを作成 |
| `gh: command not found` | gh CLIが未インストール | [gh CLIの準備](#gh-cliの準備)の手順でインストール |
| `gh の認証が必要です` | gh CLIが未認証 | `gh auth login`を実行 |
| 既存ファイルの上書き確認が出る | 同じ日付のノートが既に存在 | `y`で上書き、`N`でキャンセル |

## Obsidianデイリーノート自動化のまとめ

この記事では、シェルスクリプトを使ったObsidianデイリーノート自動化の導入方法を解説しました。

- **setup.sh**でボールトを作成し、Obsidianで開く
- **daily-task.sh**で毎日のタスクノートを自動生成する
- 未完了タスクは翌日に自動で持ち越される
- **sync-to-github.sh**で`#github`タグ付きタスクをGitHub Issuesに登録する
- テンプレートを編集すれば、自分の業務スタイルに合わせてカスタマイズできる

特別なプラグインや有料ツールは不要で、bashとObsidian（無料）だけで完結します。まずは`setup.sh`を実行して、今日のデイリーノートを作ってみてください。
