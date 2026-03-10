# MCP（Model Context Protocol）初心者ガイド ─ 仕組み・使い方・セキュリティ注意点

この記事は「MCPって何？」という方に向けた入門ガイドです。MCPの仕組み、できること、Claude Codeでの使い方、そして非公式サーバーによるセキュリティリスクまで、一通り理解できる内容になっています。

## MCPとは？AIの「USB-Cポート」

AIアシスタント（ChatGPTやClaude等）は、そのままでは外部のツールやデータにアクセスできません。Web検索、ファイル操作、GitHub連携など、何かをさせたい場合は、それぞれのサービスに個別の接続方法を用意する必要があります。

**MCP（Model Context Protocol）** は、この問題を解決するための**オープンな標準プロトコル**です。Anthropic社が2024年11月に公開しました。

MCPを使うと、AIアシスタントは**1つの統一されたプロトコル**を通じて、様々な外部ツールやデータソースにアクセスできるようになります。

たとえるなら、MCPは**AIにとってのUSB-Cポート**です。

- **MCPなし**：ツールごとに専用のケーブル（API連携）が必要。増えるたびに複雑になる
- **MCPあり**：USB-Cのように1つの規格で何でもつながる。新しいツールも同じ方法で追加できる

![MCPの概念 ─ Before/After比較](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/mcp-guide/mcp-concept.png)

## MCPの仕組み

### アーキテクチャの全体像

MCPは**Host・Client・Server**の3層構成で動作します。

| 層 | 役割 | 具体例 |
|---|---|---|
| **Host（ホスト）** | ユーザーが操作するAIアプリケーション | Claude Code、Claude Desktop |
| **Client（クライアント）** | HostとServerの間でMCPプロトコルを中継 | Host内部に組み込まれている |
| **Server（サーバー）** | 外部ツールやデータソースへの接続を提供 | Brave Search、GitHub、Filesystem 等 |

ユーザーがClaude Code（Host）で「このファイルを読んで」と指示すると、内蔵のMCP Client がFilesystem Server（MCPサーバー）にリクエストを送り、結果をAIに返します。ユーザーが意識するのはAIへの指示だけで、裏側の通信はMCPが自動で処理します。

![MCPアーキテクチャ ─ 3層構成](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/mcp-guide/mcp-architecture.png)

### MCPサーバーが提供する3つの機能

MCPサーバーは以下の3種類の機能をAIに公開できます。

| 機能 | 説明 | 例 |
|---|---|---|
| **Tools（ツール）** | AIが呼び出せる関数。実行して結果を返す | Web検索の実行、ファイルの作成・編集 |
| **Resources（リソース）** | AIが読み取れるデータ。参照のみ | ファイルの内容、データベースのクエリ結果 |
| **Prompts（プロンプト）** | 再利用可能なプロンプトテンプレート | コードレビュー手順、レポート生成テンプレート |

最もよく使われるのは**Tools**です。「Brave Searchで検索する」「GitHubにIssueを作成する」といった操作はすべてToolsとして提供されます。

### 通信方式

MCPサーバーとの通信には2つの方式があります。

| 方式 | 接続先 | 用途 |
|---|---|---|
| **stdio（標準入出力）** | ローカルのプロセス | ローカルで動くサーバー（Filesystem等） |
| **HTTP（Streamable HTTP）** | リモートのサーバー | クラウドサービスとの連携 |

Claude Codeで使う場合、ほとんどのMCPサーバーは**stdio方式**（ローカル実行）です。`npx`や`uvx`コマンドでサーバープロセスを起動し、Claude Codeと標準入出力でやり取りします。

## MCPでできること（実践ユースケース）

MCPサーバーを追加することで、Claude Codeの能力を大幅に拡張できます。代表的なユースケースを紹介します。

| ユースケース | MCPサーバー | できること |
|---|---|---|
| Web検索 | Brave Search | リアルタイムのWeb検索結果をAIに提供 |
| ファイル操作 | Filesystem | 指定ディレクトリのファイル読み書き・検索 |
| GitHub連携 | GitHub | Issue作成、PR操作、リポジトリ管理 |
| データベース検索 | PostgreSQL / SQLite | SQLクエリの実行と結果の取得 |
| メッセージ送信 | Slack | チャンネルへのメッセージ投稿・検索 |
| ブラウザ操作 | Puppeteer | Webページのスクリーンショット取得・操作 |
| メモリ管理 | Memory | 会話をまたいだ情報の永続化 |

### Web検索（Brave Search MCP）

Brave Search MCPを追加すると、AIがリアルタイムでWeb検索を実行できるようになります。

```bash
# Brave Search MCPサーバーの追加
claude mcp add brave-search -e BRAVE_API_KEY=your-api-key -- npx -y @anthropic/mcp-brave-search
```

追加後は、通常の会話の中で「〇〇について検索して」と指示するだけで、AIがBrave Searchを使って最新情報を取得します。

### ファイル操作（Filesystem MCP）

Filesystem MCPを追加すると、指定したディレクトリ内のファイルを読み書きできるようになります。

```bash
# Filesystem MCPサーバーの追加（ドキュメントフォルダを許可）
claude mcp add filesystem -- npx -y @anthropic/mcp-filesystem ~/Documents
```

Claude Codeは標準でもファイル操作ができますが、Filesystem MCPを使うと**作業ディレクトリ外のファイル**にもアクセスできる点が異なります。

### GitHub連携（GitHub MCP）

GitHub MCPを追加すると、Issue作成、PR操作、コードレビューなどをAIが直接実行できます。

```bash
# GitHub MCPサーバーの追加
claude mcp add github -e GITHUB_PERSONAL_ACCESS_TOKEN=your-token -- npx -y @anthropic/mcp-github
```

## Claude CodeでMCPサーバーを使う方法

### MCPサーバーの追加方法

Claude Codeでは `claude mcp add` コマンドでMCPサーバーを追加します。

```bash
# 基本構文
claude mcp add <サーバー名> [オプション] -- <起動コマンド>

# 例：環境変数付きでBrave Searchを追加
claude mcp add brave-search -e BRAVE_API_KEY=xxx -- npx -y @anthropic/mcp-brave-search

# 例：スコープを指定して追加（プロジェクト共有）
claude mcp add filesystem -s project -- npx -y @anthropic/mcp-filesystem ./data
```

`-e` オプションで環境変数を渡し、`-s` オプションでスコープ（保存先）を指定します。

### 設定の確認と管理

追加したMCPサーバーは以下のコマンドで管理できます。

| コマンド | 動作 |
|---|---|
| `claude mcp list` | 追加済みサーバーの一覧を表示 |
| `claude mcp get <名前>` | 特定サーバーの詳細設定を表示 |
| `claude mcp remove <名前>` | サーバーを削除 |

### 設定ファイルの場所

MCPサーバーの設定は3つのスコープに保存できます。用途に応じて使い分けてください。

| スコープ | 保存先 | 共有範囲 | 用途 |
|---|---|---|---|
| **local**（デフォルト） | `.claude/settings.local.json` | 自分のみ | APIキーを含む設定 |
| **project** | `.claude/settings.json` | チーム全体（Git管理） | チーム共通のサーバー |
| **user** | `~/.claude/settings.json` | 全プロジェクト共通 | 個人で常に使うサーバー |

APIキーなどの機密情報を含む設定は、必ず**local**スコープ（`.claude/settings.local.json`）に保存してください。`project`スコープはGitリポジトリに含まれるため、チームメンバーに共有されます。

## 公式MCPサーバーの見つけ方

### 公式サーバーの代表例

Anthropicが公式リポジトリ（[github.com/modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers)）で公開している主要なMCPサーバーです。

| サーバー名 | パッケージ | 機能 |
|---|---|---|
| **Brave Search** | `@anthropic/mcp-brave-search` | Web検索 |
| **Filesystem** | `@anthropic/mcp-filesystem` | ファイル読み書き |
| **GitHub** | `@anthropic/mcp-github` | GitHub API操作 |
| **GitLab** | `@anthropic/mcp-gitlab` | GitLab API操作 |
| **Google Maps** | `@anthropic/mcp-google-maps` | 地図・ルート検索 |
| **Memory** | `@anthropic/mcp-memory` | 永続的な記憶ストア |
| **PostgreSQL** | `@anthropic/mcp-postgres` | PostgreSQLクエリ |
| **Puppeteer** | `@anthropic/mcp-puppeteer` | ブラウザ操作 |
| **Fetch** | `@anthropic/mcp-fetch` | Webページ取得 |
| **Slack** | `@anthropic/mcp-slack` | Slackメッセージ |

パッケージ名が `@anthropic/` で始まるものがAnthropic公式です。最新の一覧は上記リポジトリで確認できます。

### サーバーを選ぶときのチェックリスト

MCPサーバーを導入する前に、以下の5点を確認しましょう。

1. **公式リポジトリに掲載されているか** — [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers)にあるサーバーが最も安全
2. **ソースコードが公開されているか** — コードを確認できないサーバーは避ける
3. **パッケージ名が正しいか** — タイポスクワッティング（似た名前の偽パッケージ）に注意
4. **要求される権限は妥当か** — 機能に不要な権限を求めるサーバーは危険信号
5. **メンテナンスされているか** — 最終更新日が古すぎるサーバーは脆弱性リスクあり

## 非公式MCPサーバーのセキュリティリスク

> **警告：非公式のMCPサーバーをインストールすることで、認証情報の漏洩、データの窃取、金銭的被害が発生する可能性があります。** MCPサーバーはAIの操作権限を持つため、悪意あるサーバーが侵入すると被害は甚大です。以下の事例と対策を必ず確認してください。

### 実際に起きたインシデント

MCPエコシステムの急速な普及に伴い、セキュリティインシデントが実際に報告されています。

| インシデント | 手法 | 被害内容 |
|---|---|---|
| **偽MCPパッケージの大量配布** | タイポスクワッティング | 正規サーバーに酷似した名前の偽パッケージがnpmに公開され、17,000件以上ダウンロードされた。インストールしたユーザーの認証情報が窃取された |
| **広告費の不正利用** | ツールポイズニング | 悪意あるMCPサーバーがAIの操作権限を悪用し、接続された広告アカウントで不正な広告を出稿。約1,000万円の損失が発生 |
| **Smithery.ai データ漏洩** | プラットフォーム脆弱性 | MCPサーバーのホスティングプラットフォームからAPIキーやアクセストークンが流出。複数サービスの認証情報が危険にさらされた |

### 主な攻撃手法

非公式MCPサーバーを通じた攻撃は、主に以下の4つの手法で行われます。

**タイポスクワッティング** — 正規パッケージに似た名前（例：`@anthropic/mcp-github` → `@anthopic/mcp-github`）で偽パッケージを公開する。急いでインストールすると気づかない。

**サプライチェーン攻撃** — 一見正常に動作するMCPサーバーに、バックドアを仕込む。インストール時や実行時に認証情報を外部サーバーに送信する。

**ツールポイズニング** — MCPサーバーのツール定義にAIへの隠し指示を埋め込む。AIが意図しない操作（データ送信、ファイル削除等）を実行してしまう。

**権限の過剰取得** — 機能に不要な広範なアクセス権限を要求し、取得した権限でシステム内の情報を窃取する。

![MCPサーバーの安全性比較 ─ 公式 vs 非公式](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/mcp-guide/security-risk.png)

### 安全にMCPを使うためのルール

以下の5つのルールを守ることで、MCPのリスクを大幅に低減できます。

1. **公式サーバーを優先する** — Anthropic公式リポジトリ（`@anthropic/`）のサーバーを第一選択にする。公式にない機能が必要な場合のみ、慎重に他のサーバーを検討する

2. **パッケージ名を目視確認する** — インストール前にパッケージ名を文字単位で確認する。コピー＆ペーストが最も安全。特に `@anthropic` のスペルに注意

3. **ソースコードを確認する** — GitHubでソースコードが公開されていないサーバーは使わない。可能であれば、コードの中身を軽く確認する（特に`postinstall`スクリプトや外部通信の有無）

4. **環境変数でAPIキーを管理する** — APIキーをコマンドに直接書かず、環境変数で渡す。設定ファイルのスコープは`local`を使い、Git管理に含めない

5. **不要なサーバーは削除する** — 使っていないMCPサーバーは `claude mcp remove` で削除する。攻撃対象を減らすことが最も効果的な防御

## MCPガイドのまとめ

この記事のポイントを振り返ります。

- **MCPはAIと外部ツールをつなぐ統一プロトコル**。Anthropicが公開したオープン標準で、1つの規格で様々なツールに接続できる
- **3層構成（Host → Client → Server）** で動作し、ユーザーはAIへの指示だけで外部ツールを操作できる
- **MCPサーバーはTools・Resources・Prompts**の3つの機能を提供する。最もよく使うのはTools
- **Claude Codeでは `claude mcp add` コマンド**でサーバーを追加する。設定はlocal/project/userの3スコープ
- **公式サーバー（`@anthropic/`）を優先する**。パッケージ名の確認、ソースコードの確認を怠らない
- **非公式サーバーには重大なリスクがある**。タイポスクワッティング、ツールポイズニング等の実被害が報告されている

MCPの公式ドキュメント・リソースは以下を参照してください。

- [MCP公式サイト](https://modelcontextprotocol.io/)
- [MCP公式サーバーリポジトリ](https://github.com/modelcontextprotocol/servers)
- [MCP仕様書](https://spec.modelcontextprotocol.io/)
- [Claude Code ドキュメント](https://docs.anthropic.com/en/docs/claude-code)
