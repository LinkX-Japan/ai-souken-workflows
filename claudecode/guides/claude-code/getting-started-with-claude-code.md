## Claude Code 入門ガイド

## Claude Codeとは？

Claude Codeとは、Anthropicが開発した**AIコーディングエージェント**です。名前に「Code」とついているものの、コーディングだけでなく、**画像生成や文書作成、一般的なチャット**など様々な用途で使用できます。

実際にパソコン内のファイルの作成や編集を自律的に行えるため、従来のチャットAIとは一線を画す存在といえるでしょう。

## Claude CodeとGitHub Copilotの比較

Claude CodeとGitHub Copilotはどちらも**AIコーディングツール**ですが、生まれた背景や得意分野が異なります。

GitHub Copilotはもともとエディタ内の**コード補完ツール**として登場しましたが、現在は**Agent Mode**や**Copilot CLI**を搭載し、複数ファイルにまたがる変更やターミナルでのコマンド実行も可能になっています。

一方でClaude Codeは、最初から**ターミナルベースのエージェント**として設計されています。リポジトリ全体を読み込み、設計を理解したうえで、複数ファイルにまたがる変更を計画・実行します。

| 項目 | Claude Code | GitHub Copilot |
|---|---|---|
| **出自** | ターミナルネイティブのエージェント | エディタ補完から進化（Agent Mode搭載） |
| **動作範囲** | プロジェクト全体 | コード補完（1ファイル）＋Agent Mode（プロジェクト全体） |
| **得意なこと** | 設計・実装・テストを一括実行 | コード補完・提案に加え、Agent Modeで自律的な作業も可能 |

### Claude Codeでできること

- **プロジェクト全体を読める**
  1つのファイルだけでなく、関連するファイルを自動で探し出して内容を把握できます。プロジェクトに関する質問にも回答してくれるため、コードベースの理解が格段に早まります。

- **コードの実行**
  テストの実行やビルド（コードを動く状態にする作業）を行えます。Gitでの変更管理なども直接操作できるので、ターミナル上で開発作業が完結するでしょう。

- **拡張思考**
  コードを書き始める前に、どういったアプローチで進めるかを考える機能です。いきなりコードを作り始めるのではなく、方針を示した後で実装を行ってくれるため、意図しない方向に進むリスクを減らせます。

![ターミナルでのClaudeCode](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/getting-started/claude-talk.png)

### 料金

Claude CodeとGitHub Copilotの料金を比較してみましょう。

![料金比較](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/getting-started/claude-code-vs-copilot-pricing.png)

Claude Codeを利用するには**有料プラン（Pro $20/月〜）への加入が必須**です。CLIでもVS Codeでも同様に有料プランが必要になります。なお、Claude.ai（Webチャット版）には無料枠がありますが、これはClaude Codeとは別のサービスです。

一方でGitHub Copilotは無料プラン（月2,000回の補完＋50回のプレミアムリクエスト）があり、制限付きながら無料で利用を始められます。コスト面ではGitHub Copilotのほうが導入しやすいといえるでしょう。

## Claude Codeの始め方

Claude Codeを始めるには以下の環境が必要です。

| 項目 | 要件 |
|---|---|
| **OS** | macOS 10.15以上 / Ubuntu 20.04以上 / Debian 10以上 / Windows 10以上 |
| **メモリ** | 4GB以上 |
| **シェル** | macOS/Linux: Bash, Zsh, Fish / Windows: PowerShell, CMD, Git Bashから起動可能（内部的にGit Bashを使用） |

以前はWindowsでの使用にNode.jsなどが必要でしたが、現在はインストール不要になっています。

まず[Claude公式サイト](https://claude.ai/)からアカウントを作成してください。Claude Codeを使用するには**有料プランへの加入が必須**ですので、プランへの登録も合わせて行いましょう。

### インストールと初期設定

インストール方法は環境によって異なります。

#### macOS / Linux / WSL の場合

ターミナルを開いて以下のコマンドを実行してください。

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

#### Windowsの場合

PowerShellを**管理者として**開いて以下のコマンドを実行します。PowerShellとは、Windowsに標準搭載されているコマンドライン環境のことです。

```powershell
irm https://claude.ai/install.ps1 | iex
```

下のように表示されればインストール成功です。

![インストール成功画面](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/getting-started/claude_install.png)

#### インストール確認

正常にインストールされたか確認するために、以下のコマンドを実行しましょう。

```bash
claude --version
```

バージョン番号が表示されれば成功です。

![バージョン表示](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/getting-started/version.png)

### 起動とログイン

ターミナルで**プロジェクトディレクトリ**に移動し、Claude Codeを起動します。プロジェクトディレクトリとは、プロジェクトが入っている一番上のフォルダのことです。

今回は `ai-souken-workflows` のフォルダで作業するため、そこに移動してから起動しましょう。

```bash
cd プロジェクトフォルダ
claude
```

初回起動時はログインが必要です。以下のコマンドを実行してください。

```bash
/login
```

実行すると認証方法の選択画面が表示されます。自分のプランに合わせて選択すると、ブラウザが自動的に開くので、そこでログインと認証を行いましょう。

```
Select login method:

 ❯ 1. Claude account with subscription · Pro, Max, Team, or Enterprise

   2. Anthropic Console account · API usage billing

   3. 3rd-party platform · Amazon Bedrock, Microsoft Foundry, or Vertex AI
```

## 初心者・個人開発者のためのClaude Code活用方法

Claude Codeはプログラミングの技術がなくても、自分の作りたいものを形にできるツールです。しかし、効率よく思い描いたものを作るには**使い方のコツ**が重要になります。

ポイントは、「何をしたいのか」を曖昧にしないことです。**目的・背景・制約・完了条件を具体的に伝える**ようにしましょう。機能追加や修正は一度に大きく依頼するのではなく、**小さな単位で分けて進める**と品質が安定します。テスト方法や実行コマンドも共有すると、さらに精度が向上するでしょう。

### アイデアからコードを作る

これまでは、どれほど優れたアイデアが浮かんでも、コーディングの知識や実装スキルがなければ形にすることは困難でした。自分で開発できなければ外部に発注するしかなく、時間やコストが大きなハードルだったのが現実です。

しかし、Claude Codeの登場によって状況は大きく変わりました。**アイデアを具体的な要件として言語化し、目的や条件を明確に伝える**ことで、実装案やコードを提案してもらいながら自分の手で形にできるようになったのです。

専門的な知識が十分でなくても、対話を通じて修正や改善を重ねられるため、試行錯誤のスピードが格段に向上します。Claude Codeは単なる補助ツールではなく、個人がアイデアを実行可能なプロダクトへ変換するための**"開発パートナー"**といえる存在でしょう。

### 実践：タスクリスト生成スクリプトを作ってみる

ここでは実際にClaude Codeを使って、毎日のタスクリストを生成するシェルスクリプトを作成してみましょう。以下のようなプロンプトを入力します。

```
毎日のタスクリストを生成するスクリプトを作ってください。
- 今日の日付をファイル名に含める
- TODOテンプレートを含める
- tasks/ディレクトリに保存
```

![プロンプト入力](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/getting-started/tasklistcommand.png)

このプロンプトを実行すると、以下のようなスクリプトが生成されます。

```bash
#!/usr/bin/env bash
# daily-task.sh

set -euo pipefail

# --- 設定 ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TASKS_DIR="$SCRIPT_DIR"
TODAY=$(date +%Y-%m-%d)
DAY_OF_WEEK=$(date +%u)
DAYS=("" "月" "火" "水" "木" "金" "土" "日")
DAY_JP="${DAYS[$DAY_OF_WEEK]}"

OUTPUT_FILE="$TASKS_DIR/$TODAY.md"

# --- tasks/ ディレクトリを作成 ---
mkdir -p "$TASKS_DIR"

# --- 既存ファイルの確認 ---
if [ -f "$OUTPUT_FILE" ]; then
    echo "今日のタスクファイルは既に存在します: $OUTPUT_FILE"
    read -rp "上書きしますか？ (y/N): " CONFIRM
    if [[ ! "$CONFIRM" =~ ^[yY]$ ]]; then
        echo "キャンセルしました。"
        exit 0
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
```

以下のコマンドで実行権限を付与し、スクリプトを実行します。

```bash
chmod +x daily-task/daily-task.sh
./daily-task/daily-task.sh
```

実行すると、`2026-02-25.md` のように日付がファイル名になったタスクファイルが生成されます。

![生成されたタスクリスト](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/getting-started/tasklist.png)

## まとめ：Claude Codeで個人開発をスタートしよう

Claude Codeは、プログラミング経験が少ない方でもアイデアを形にできる強力なツールです。本記事で紹介したように、環境構築からスクリプトの作成まで、対話を通じてステップバイステップで進められます。

まずは小さなスクリプトから始めて、徐々に大きなプロジェクトに挑戦してみてください。Claude Codeとの対話を重ねるほど、効果的な使い方が身についていくでしょう。
