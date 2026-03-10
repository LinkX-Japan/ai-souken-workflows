## Agent Skillのテスト・デバッグ方法

スキルを作った後は、**ちゃんと動作するかの確認**が必要です。

スキルは自動的に発動するので、基本的にはdescriptionに書いたような質問を投げかけるだけでテストできます。ただし、テストでは**どのような言い回しで発動するか**まで確認しましょう。

例えば先ほど作った図解スキルは、どう聞いたら発動するでしょうか？

```
仕組みをわかりやすい図で説明して
```

これは「**図**」という言葉が入っているため発動します。では次はどうでしょう。

```
この仕組みの全体像を見せて
```

これは「図」という言葉が入っていないため**発動しない可能性があります**。その際にはSKILL.mdのdescriptionに言い回しを追加していきます。

### スキルが発動しないときの対処法

スキルが発動しないとき、原因は大きく**4つ**に分かれます。多い順に紹介します。

#### 原因1: descriptionが曖昧（最も多い）

例えばdescriptionを次のようにしたとします。

```
description: Helps with images
```

これではClaudeは何のスキルなのか判断できず、スキルを使えません。**いつ、どういったときに、どのように使うものなのか**を必ず明記しましょう。

#### 原因2: ファイルパスが間違っている

スキルのファイルは `.claude/skills/` の中に置く必要があります。正しい場所にあるか確認するには以下のコマンドを実行しましょう。

```bash
# Personal Skillsの場合
ls ~/.claude/skills/article-diagram/SKILL.md

# Project Skillsの場合
ls .claude/skills/article-diagram/SKILL.md
```

ファイルが表示されない場合、パスが間違っています。

#### 原因3: YAMLフロントマターの構文エラー

フロントマターに構文のミスが**ある**とスキル全体が読み込まれず、発動しません。よくあるミス:

- ファイル先頭の `---` が抜けている
- スペースではなくTabを使っている
- インデントがずれている

Claude Codeに「このSKILL.mdの構文をチェックして」と確認してもらうのも有効です。

#### 原因4: Claude Codeを再起動していない

SKILL.mdを作成・変更した後は、**Claude Codeの再起動が必要**です。作った後は必ず再起動を忘れずに行いましょう。

### 複数スキルの競合を防ぐ方法

スキルが1つしかないうちは問題になりませんが、増えてくると**「間違ったスキルが発動する」「どちらを使うべきかClaudeが迷う」**という競合が起きることがあります。

Claudeはユーザーの質問が来たときにdescriptionを見比べて最適なものを判断します。そのため**似たようなdescriptionがあると、間違ったほうを選ぶ可能性**が出てきます。

例えば以下のようなスキルA、Bがあるとします。

```
# スキルA
name: sales-data-analyzer
description: >
  Analyze data and generate reports.
  Use when analyzing data.

# スキルB
name: log-analyzer
description: >
  Analyze data and find issues.
  Use when analyzing data.
```

スキルAは売上データを分析してレポートを作るもの、スキルBはログを分析して問題を見つけるものです。しかし、どちらにも「Analyze data」が入っているためClaudeが迷ってしまい、間違ったほうを使うことが起きます。

対策は**descriptionをわかりやすく分ける**ことです。それぞれのスキルに**固有のキーワード**を入れることを意識しましょう。

| | 悪い例 | 良い例 |
|---|---|---|
| **スキルA** | Analyze data and generate reports | Analyze **sales CSV files** and generate **revenue reports** |
| **スキルB** | Analyze data and find issues | Analyze **server log files** and find **errors or anomalies** |

## Agent Skillのまとめ

Agent Skillを活用すると:

- 普段頼んでいることを**もっと簡単に**頼める
- 出力の形式を**統一**して、わかりやすい結果を毎回得られる
- ツール制限で**意図しない操作を防げる**

作業の短縮と品質の安定化が期待できるので、ぜひ活用してみてください。
