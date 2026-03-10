## GitHub Actionsとは？概要

GitHub Actionsとは、GitHubリポジトリに組み込まれた**自動化機能**です。「コードをプッシュしたらテストを実行する」「プルリクエストが作られたらコードチェックを走らせる」「mainにマージされたらデプロイする」といった作業を、**手動で行わずに自動で実行**できます。

こうした「コードの変更をきっかけに、ビルド・テスト・デプロイを自動で行う仕組み」のことを**CI/CD（継続的インテグレーション / 継続的デリバリー）**と呼びます。GitHub Actionsは、このCI/CDをGitHub上で完結できるサービスです。

チーム開発では、メンバーが増えるほど「テストの実行し忘れ」や「手作業でのデプロイミス」が起きやすくなります。GitHub Actionsを導入することで、こうしたヒューマンエラーを防ぎ、開発のスピードと品質を同時に向上させることができます。

前提知識としてGitとGitHubの基本操作が必要です。まだ不安な方は[Git・GitHub入門ガイド](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/github/git-github-essentials.md)を先にお読みください。

![Actionsの概要イメージ](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/github/images/github-actions/actions-overview.png)

## GitHub Actionsの基本用語

GitHub Actionsを使うにはいくつかの用語を知っておく必要があります。最初にまとめて確認しておきましょう。

### ワークフローとジョブ

**ワークフロー（Workflow）**とは、自動化の処理全体を定義したものです。そして、ワークフローの中には1つ以上の**ジョブ（Job）**が含まれます。ジョブとは「まとまった作業単位」のことで、たとえば「テストを実行するジョブ」「ビルドするジョブ」のように分けて定義します。

| 用語 | 意味 | 例 |
|---|---|---|
| **ワークフロー** | 自動化の処理全体 | CI/CDパイプライン |
| **ジョブ** | ワークフロー内のまとまった作業単位 | テスト実行、ビルド、デプロイ |

### トリガー（on）

**トリガー**とは、ワークフローを「いつ実行するか」を指定する条件です。YAMLファイルの `on` キーで定義します。

よく使うトリガーは以下のとおりです。

| トリガー | 実行タイミング |
|---|---|
| `push` | コードがプッシュされたとき |
| `pull_request` | プルリクエストが作成・更新されたとき |
| `schedule` | 指定したスケジュール（cron式）で定期実行 |
| `workflow_dispatch` | GitHub画面から手動で実行 |

### ステップとアクション

ジョブの中には1つ以上の**ステップ（Step）**があります。ステップとは、ジョブ内で順番に実行される個々の処理のことです。

ステップでは、自分でコマンドを書く（`run`）か、**アクション（Action）**を呼び出す（`uses`）かのどちらかを指定します。アクションとは、GitHubや他のユーザーが公開している**再利用可能な処理のパッケージ**です。

```yaml
steps:
  # アクションを呼び出す例（コードをチェックアウト）
  - uses: actions/checkout@v4

  # コマンドを直接書く例
  - run: echo "Hello, GitHub Actions!"
```

![階層構造](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/github/images/github-actions/actions-hierarchy.png)

## GitHub Actionsのワークフローを作成する

ここからは実際にワークフローを作成してみましょう。初めての方でも迷わないよう、ディレクトリの作成からワークフローの実行・結果確認までをステップごとに進めていきます。

### YAMLファイルの配置場所

ワークフローのYAMLファイルは、プロジェクト内の `.github/workflows/` ディレクトリに配置します。このディレクトリがなければ作成してください。

```bash
# ワークフロー用のディレクトリを作成
mkdir -p .github/workflows
```

![コマンド実行時](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/github/images/github-actions/mkdir.png)

YAMLファイルもコードと同じくGitで管理されるファイルです。コミットしてGitHubにプッシュすれば、**チームメンバー全員のリポジトリに共有**されます。つまり、一度ワークフローを作成してプッシュすれば、チーム全員の作業に対して同じ自動化が適用されます。

ファイル名は自由ですが、内容がわかる名前にしておくと管理しやすくなります（例：`ci.yml`、`deploy.yml`）。

### YAMLの書き方の基本

ワークフローは**YAML（ヤムル）**という形式で記述します。YAMLはJSON（設定ファイルでよく使われるフォーマット）と同じくデータを構造化するための記法ですが、**インデント（字下げ）で階層を表す**ため、人間にとって読みやすいのが特徴です。

YAMLで覚えておくべきルールは3つだけです。

```yaml
# 1. 「キー: 値」の形式でデータを書く
name: Hello World

# 2. インデント（半角スペース2つ）で階層（親子関係）を表す
jobs:
  test:                  # jobsの子要素
    runs-on: ubuntu-latest  # testの子要素

# 3. 「-」でリスト（箇条書き）を表す
steps:
  - name: ステップ1
    run: echo "1番目"
  - name: ステップ2
    run: echo "2番目"
```

**注意点：インデントには必ず半角スペースを使ってください。** タブ文字を使うとエラーになります。スペースの数はファイル内で統一されていれば動作しますが、**半角スペース2つ**が慣例です。

### 最小構成のワークフロー

YAMLの書き方がわかったところで、最もシンプルなワークフローを作ってみましょう。以下の内容で `.github/workflows/hello.yml` を作成します。

```yaml
# ワークフローの名前（GitHub上の表示名）
name: Hello World

# トリガー：pushされたときに実行
on: push

# ジョブの定義
jobs:
  # 「greet」という名前のジョブ
  greet:
    # 実行環境（Ubuntu最新版の仮想マシン）
    runs-on: ubuntu-latest

    # ステップの定義
    steps:
      # ステップ1：メッセージを表示
      - name: Say Hello
        run: echo "Hello, GitHub Actions!"
```

このワークフローの各パーツを分解すると、以下のようになります。

| パーツ | 該当行 | 役割 |
|---|---|---|
| **name** | `name: Hello World` | GitHubのActionsタブに表示される名前 |
| **on** | `on: push` | いつ実行するか（プッシュ時） |
| **jobs** | `jobs:` 以下 | 何を実行するかの定義 |
| **runs-on** | `runs-on: ubuntu-latest` | どの環境で動かすか（GitHubが用意する仮想マシン） |
| **steps** | `steps:` 以下 | ジョブ内で順番に実行する処理 |

`runs-on` で指定する実行環境は、自分のPCではなく**GitHubが用意するクラウド上の仮想マシン**です。そのため、自分のPCがオフラインでもワークフローは動作します。

### ワークフローを実行して確認する

作成したYAMLファイルをコミットしてプッシュすると、ワークフローが自動で実行されます。

```bash
# YAMLファイルをステージングに追加
git add .github/workflows/hello.yml

# コミット
git commit -m "GitHub Actionsのテストワークフローを追加"

# プッシュ（これをきっかけにワークフローが動く）
git push
```
上記のコマンドを行うと以下のような結果が出ます。

![コマンド実行](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/github/images/github-actions/actions_test.png)

プッシュが完了したら、GitHubのリポジトリページを開いてください。

**実行結果の確認手順：**

1. リポジトリページ上部の「**Actions**」タブをクリック
2. 実行されたワークフローの一覧が表示される
3. ワークフロー名（「Hello World」）をクリックして詳細を開く
4. ジョブ名（「greet」）をクリックすると、各ステップのログが確認できる

![Actions結果](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/github/images/github-actions/actions.png)

緑色のチェックマークが表示されれば成功です。ログの中に `Hello, GitHub Actions!` と表示されていることを確認しましょう。

赤いバツマークが表示された場合は、以下のポイントをチェックしてください。

- **YAMLのインデントが正しいか**（タブではなく半角スペースを使っているか）
- **コロンの後にスペースがあるか**（`name:Hello` ではなく `name: Hello`）
- **ファイルの配置場所が正しいか**（`.github/workflows/` 内にあるか）

### ワークフローを編集して再実行する

ワークフローの内容を変更したい場合は、YAMLファイルを編集して再度プッシュするだけです。たとえば、ステップを追加してみましょう。

```yaml
steps:
  - name: Say Hello
    run: echo "Hello, GitHub Actions!"
  # ステップを追加
  - name: Show Date
    run: date
```

```bash
git add .github/workflows/hello.yml
git commit -m "ワークフローに日時表示ステップを追加"
git push
```

プッシュするたびにワークフローが実行されるので、Actionsタブで新しい実行結果を確認できます。このように**「編集 → プッシュ → 結果確認」のサイクルを回しながら**、ワークフローを少しずつ育てていくのが基本的な進め方です。

## GitHub Actionsの実践例

基本がわかったところで、実務で使える3つのパターンを紹介します。

### プッシュ時にテストを自動実行

コードがプッシュされるたびにテストを自動実行するワークフローです。テストの実行し忘れを防ぎ、問題のあるコードが混入するリスクを減らせます。

以下はNode.jsプロジェクトの例です。

```yaml
name: Run Tests

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest

    steps:
      # リポジトリのコードを取得
      - uses: actions/checkout@v4

      # Node.jsのセットアップ
      - uses: actions/setup-node@v4
        with:
          node-version: '20'

      # 依存パッケージのインストール
      - run: npm install

      # テストの実行
      - run: npm test
```

`actions/checkout@v4` や `actions/setup-node@v4` は、GitHubが公式に提供しているアクションです。コードの取得や環境構築といった定番の処理を、1行で呼び出せます。

### プルリクエスト時にレビューチェック

プルリクエストが作成されたときにコードのフォーマットチェックを行うワークフローです。レビュー前に機械的なチェックを済ませることで、レビューの効率が上がります。

```yaml
name: Lint Check

on:
  pull_request:
    branches: [main]

jobs:
  lint:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v4

      - uses: actions/setup-node@v4
        with:
          node-version: '20'

      - run: npm install

      # フォーマットチェックの実行
      - run: npm run lint
```

プルリクエスト画面にチェック結果が表示されるため、レビュアーはコードの内容に集中できます。

### mainマージ時にデプロイ

`main` ブランチにマージされたタイミングで自動デプロイを行うワークフローです。手動デプロイによるミスや手順漏れを防げます。

```yaml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v4

      # ビルド
      - run: npm install
      - run: npm run build

      # デプロイ（例：GitHub Pagesへの公開）
      - uses: peaceiris/actions-gh-pages@v4
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: ./dist
```

`${{ secrets.GITHUB_TOKEN }}` は、GitHubが自動で生成するトークンです。リポジトリに対する操作権限を持ち、手動でのトークン設定は不要です。

## GitHub Actionsのユースケース

CI/CD以外にも、GitHub Actionsはさまざまな場面で活用されています。

- **テストの自動実行（CI）**
  プッシュやプルリクエストのたびにテストを走らせ、コードの品質を常に保つ。

- **自動デプロイ（CD）**
  mainブランチへのマージをきっかけに、本番環境やステージング環境へ自動でデプロイする。

- **コードフォーマット・静的解析**
  コーディング規約への準拠チェックやセキュリティスキャンを自動化し、レビューの負担を減らす。

- **定期実行タスク**
  `schedule` トリガーを使い、毎日のデータバックアップやレポート生成を定期的に実行する。

- **Issueやプルリクエストの自動管理**
  新しいIssueにラベルを自動付与したり、古いIssueを自動でクローズしたりする。

- **通知連携**
  ワークフローの結果をSlackやメールに通知し、チーム全員が状況を把握できるようにする。

## GitHub Actions利用時の注意点

GitHub Actionsを使う際に知っておくべきポイントをまとめます。

- **無料枠の制限を把握する**
  パブリックリポジトリでは無料で利用できますが、プライベートリポジトリには月あたりの実行時間に上限があります（Freeプランで2,000分/月）。不要なワークフローの実行を避け、トリガー条件を適切に絞り込みましょう。

  | プラン | 月間の実行時間 |
  |---|---|
  | **Free** | 2,000分 |
  | **Team** | 3,000分 |
  | **Enterprise** | 50,000分 |

- **シークレット（秘密情報）を安全に管理する**
  APIキーやパスワードをYAMLファイルに直接書いてはいけません。GitHubの「**Settings → Secrets and variables → Actions**」からシークレットとして登録し、`${{ secrets.SECRET_NAME }}` で参照する方式を使いましょう。

- **実行時間を短くする工夫**
  依存パッケージのキャッシュ（`actions/cache`）を活用すると、毎回のインストール時間を大幅に短縮できます。また、不要なブランチでワークフローが実行されないよう、`branches` フィルターで対象を限定しましょう。

- **権限を最小限にする**
  ワークフローに必要以上の権限を与えないようにしましょう。`permissions` キーでトークンの権限スコープを明示的に制限できます。

  ```yaml
  permissions:
    contents: read
    pull-requests: write
  ```

## GitHub Actionsのまとめ

本記事では、GitHub Actionsの基礎から実践的なワークフロー作成までを解説しました。要点を振り返ります。

- **GitHub Actions**はリポジトリに組み込まれたCI/CD・自動化機能
- ワークフローは `.github/workflows/` にYAMLファイルで定義する
- **トリガー（on）**で「いつ実行するか」、**ジョブとステップ**で「何を実行するか」を指定する
- テスト自動実行・PRチェック・自動デプロイが代表的な活用パターン
- 無料枠の制限とシークレット管理を意識して運用する