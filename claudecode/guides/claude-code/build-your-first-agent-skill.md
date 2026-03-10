## Agent Skillとは？

スキルとは、**Claude の能力を拡張するためのモジュール**です。「モジュール」とは、特定の目的や役割ごとに機能や知識をまとめた、**再利用可能な構成単位**のことを指します。ひとつのスキルは、ある業務やタスクに特化した振る舞いをClaudeに追加するための**パッケージ**と考えてください。

スキルは、**SKILL.md** というファイルにあらかじめ指示内容を記述しておくことで定義します。Claude は必要に応じてその内容を**自動的に**読み込み、そこに書かれたルールや手順、前提知識に従って動作します。これにより、毎回同じ指示をプロンプトに書かなくても、一定の方針や作業手順を安定して適用できます。

さらに、スキルには単なる文章指示だけでなく、**スクリプト、テンプレート、参考資料**なども含めることができます。そのため、特定の業務フローを半自動化するための実践的な実行環境として設計することも可能です。

## Agent Skillの特徴と仕組み

Agent Skillは、Claude Codeの汎用的な能力を**特定の領域に特化させる拡張モジュール**です。一度作ればどのプロジェクトでも再利用でき、同じ指示を毎回プロンプトで繰り返す必要がなくなります。

### SKILL.mdの構成（フロントマター＋本文）

Agent Skillは**SKILL.md**というファイルに保存されています。SKILL.mdは**YAMLフロントマター**と**Markdownコンテンツ（本文）**の2つのパートで構成されています。

![SKILL.md構成](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/agent-skill/skill.md-file.png)

### YAMLフロントマター

ここはスキルの**説明文**にあたる部分です。

- **name** — スキルの識別子。小文字・数字・ハイフンのみ使用できます。
- **description** — ユーザーの質問に対してスキルを使うかどうかを**Claudeが判断するための情報**です。

descriptionは**最も重要なフィールド**であり、「なにをするか」より「**いつ使うか**」を具体的に含めるほうが効果的です。

以下のフロントマターは、コードの説明をユーザーから求められた際に使用するスキルの例です。descriptionに「**いつ使うか**」が明記されています。

```
---
name: explain-code
description: >
  Explain how code works using analogies and diagrams.
  Use when the user asks "how does this work?" or
  "explain this code".
---
```

### Markdownコンテンツ（本文）

Markdownコンテンツは**Claudeへの指示書**にあたる部分です。本文には以下のような内容を書くことができます。

#### 1. 手順・ワークフロー

作業の手順を順番に書いた指示書です。`## Instructions` の後に指示を書いていきます。

```
# Code Explainer

## Instructions
1. Start with an analogy
2. Draw an ASCII diagram
3. Walk through the code step-by-step
4. Highlight a common gotcha
```

#### 2. スタイル・制約

出力の**形式や品質を統一**するためのルールです。`## Style rules` の後に制約を書いていきます。

```
## Style rules
- Use present tense ("Add feature" not "Added feature")
- Keep summary under 50 characters
- Explain what and why, not how
```

#### 3. 具体例

Claudeの理解を助ける部分です。期待する出力を `## Example output` に記入することで、**何を目指すべきか正確に理解**してくれます。**GoodとBadの両方**を見せておくとより正確になります。

```
## Example output

Good:
  feat: add user authentication endpoint

  Add JWT-based auth for the /api/login route.
  Includes rate limiting and refresh token support.

Bad:
  updated some files
```

#### 4. サポートファイルの参照

このスキルを使用する際に参照するファイルを記入します。**必ず見に行くのではなく、必要になったら確認する**という意味になります。

```
## References
For common diagram patterns, see [diagram-patterns.md](diagram-patterns.md).
For a full walkthrough, see [examples/auth-example.md](examples/auth-example.md).
```

#### 5. 実行するコマンドやスクリプトの指定

既存のスクリプトを実行する指示を書きます。1番の「手順・ワークフロー」とは異なり、**あらかじめ用意されたスクリプトを呼び出すだけ**です。

````
## Process
Run the validation script:
```bash
python scripts/validate.py input.pdf
```
````

### プログレッシブ・ディスクロージャー

プログレッシブ・ディスクロージャーとは一言でいうと**読み込み戦略**です。Agent Skillの設計で特に重要な仕組みです。

**コンテキストウィンドウ**とは、AIモデルが一度に読み取って処理できるテキスト量の上限のことです。もしスキルに参照ファイルを書いたとして、毎回すべて読み込むとそれだけでコンテキストが圧迫されてしまいます。

そのため、Agent Skillは**3段階に分けて情報を読み込む**設計になっています。

| 読み込みタイミング | 内容 | 具体例 |
|---|---|---|
| **常時**（起動時） | `description` のみ | スキル一覧としてシステムプロンプトに表示 |
| **発動時** | `SKILL.md` の本文 | Claude がスキルを使うと判断したとき |
| **必要時** | サポートファイル | SKILL.md から参照されたファイルだけ |

![プログレッシブ・ディスクロージャー](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/agent-skill/progressivedisclosure.png)

### スラッシュコマンドとの違い

スラッシュコマンドとAgent Skillは**根本的に呼び出し方が異なります**。

| | スラッシュコマンド | Agent Skill |
|---|---|---|
| **呼び出し方** | ユーザーが `/コマンド名` を入力 | **Claudeが自動的に判断して発動** |
| **発動条件** | ユーザーの明示的な操作 | descriptionに合致する質問 |
| **使い分け** | 「今すぐこれをやって」 | 「この状況ならこうして」 |

## Agent Skillの保存場所

Agent Skillは**どこに保存するかによって使える範囲が変わります**。目的に応じて保存場所を選択しましょう。

![保存場所](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/agent-skill/keepplace.png)

### Personal Skills

**自分だけがどのプロジェクトでも使える**スキルです。以下のコマンドで個人用スキルフォルダにディレクトリを作成します。

```bash
mkdir -p ~/.claude/skills/explain-code
```

![コマンド実行時](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/agent-skill/mkdircommand.png)

こんな場合に使います:

- 自分個人のワークフローや好みのスタイル
- まだ開発中で試行錯誤しているスキル
- チームに共有するほどではないが個人で使いたいもの

### Project Skills

**プロジェクトのリポジトリ内**に置くスキルです。**チーム全員が同じスキルを使用**できます。

```bash
mkdir -p .claude/skills/my-skill
```

共有の流れはGitと同じです。

```bash
git add .claude/skills/
git commit -m "Add PR review skill"
git push
```

チーム共有の**コーディング規約やレビュー基準**があるときに便利です。

### Plugin Skills

**プラグインにバンドルされて自動配置**されるものです。プラグインとは機能を追加するための拡張パッケージで、インストールするだけでその中のスキルが自動的に使えるようになります。

```bash
/plugin install document-skills@anthropic-agent-skills
```

### 優先順位

3つの保存場所に同じ名前のスキルが存在した場合、**以下の優先順位で上位が勝ちます**。

| 優先順位 | 種類 | 理由 |
|---|---|---|
| **1（最優先）** | Personal | 個人の設定が最も優先される |
| **2** | Project | プロジェクト固有の設定 |
| **3** | Plugin | 外部パッケージのデフォルト |

## Agent Skillの作り方（ステップ別）

ここでは、Agent Skillを一から作る流れを順番に説明します。今回は**画像作成の際に自動的にサイズを整えてくれるスキル**を作っていきます。これを作ることで、毎回画像のサイズを指定しなくても同じサイズで作成してくれます。

### ステップ1: ディレクトリとSKILL.mdの作成

今回は**Personal Skills**で作っていきます。どのプロジェクトで作業していても図解を作るときに適用されます。

```bash
mkdir -p ~/.claude/skills/article-diagram
```

このコマンドを実行すると `.claude/skills/` 直下に `article-diagram` ディレクトリが作成されます。

![コマンド実行時](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/agent-skill/article-diagramcommand.png)

できたディレクトリの中に **SKILL.md** を作成しましょう。今回は以下のような構成にします。

````
---
name: article-diagram
description: >
  Create article diagrams and illustrations at a fixed size of 800x450px.
  Use when the user asks to create a diagram, illustration, figure,
  flowchart, or visual explanation for an article or blog post.
---

# Article Diagram Generator

## Size Rule (MANDATORY)

All output images MUST be exactly **800×450 pixels**. This is non-negotiable.
Do not ask the user about size. Do not change the size for any reason.

## Output Format

- Format: PNG (default) or SVG if the user requests it
- Canvas: 800×450px, white background
- File name: `diagram-{descriptive-name}.png`

## When generating with HTML/CSS

If creating diagrams as HTML for screenshot or conversion:
```html
<div style="width: 800px; height: 450px; overflow: hidden;">
  <!-- diagram content here -->
</div>
```

Always set the container to exactly 800×450px.

## When using Python (matplotlib, Pillow, etc.)
```python
# matplotlib
fig, ax = plt.subplots(figsize=(800/100, 450/100), dpi=100)

# Pillow
img = Image.new('RGB', (800, 450), 'white')
```

Always pass 800×450 as the canvas size.

## Style Guidelines

- Use clear, readable fonts (minimum 14px)
- High contrast colors suitable for web articles
- Keep text concise — diagrams should be visual, not text-heavy
- Include adequate padding (at least 20px from edges)
- Use a clean, professional style appropriate for tech articles

## Validation

After generating the image, verify the dimensions:
```bash
identify -format "%wx%h" output.png
```

If the result is not `800x450`, regenerate at the correct size.

## What NOT to do

- Do NOT ask the user what size they want
- Do NOT output at any size other than 800×450
- Do NOT stretch or distort content to fit — redesign the layout instead
````

これで画像を作成する際にサイズを毎回合わせてくれます。

まずスキル前の画像生成をみてみましょう。フロー、構造図、タイムラインを３つつくるとサイズはバラバラで出力されます。

![スキル使用前](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/agent-skill/without_skill.png)

次にスキルを用いた場合です。同じく３つの画像を生成するとすべて同じサイズで統一してくれます。

![スキル使用後](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/agent-skill/with_skill.png)

### ステップ2: allowed-toolsによるツール制限

**allowed-tools** とはスキルの**安全装置**にあたります。Claude Codeは以下のようにいろいろなツールを使えます。

| ツール | できること |
|---|---|
| **Read** | ファイルの中身を読む |
| **Write** | ファイルの新規作成・上書き |
| **Grep** | ファイル内のキーワード検索 |
| **Glob** | ファイル名のパターンで検索 |
| **Bash** | ターミナルでコマンドを実行 |

例えば、コードを確認して説明してほしいとき、やってほしいのは**コードを読んで問題点を指摘すること**のみです。それにもかかわらず、WriteやBashが使えると、意図せずファイルを書き換えてしまう可能性があります。

```
allowed-tools: Read, Grep, Glob
```

このようにフロントマターに書き加えることで、**このスキルで使えるツールを制限**できます。
