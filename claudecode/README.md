# Claude Code

Claude Code と Agent Skills を活用した日本語対応ツール・ガイド・自動化スクリプト集です。

## ディレクトリ構成

| ディレクトリ | 内容 | 対象読者 |
|---|---|---|
| [guides/](guides/) | Claude Code・Agent Skills・GitHub の解説ガイド | Claude Code をこれから始める人・深く知りたい人 |
| [skills/](skills/) | 公式 Anthropic Skills 全16スキルの日本語リメイク集 | Agent Skills を日本語業務で活用したい人 |
| [scripts/](scripts/) | Claude Code で作成した業務自動化シェルスクリプト | スクリプトで業務を効率化したい人 |
| [showcase/](showcase/) | スキルで生成したサンプルファイル・HTMLデモ | スキルの実力を確認したい人 |

## Agent Skills 一覧

### ドキュメント生成
| スキル | 内容 | トリガー例 |
|---|---|---|
| [docx-jp](skills/docx-jp/) | 日本語Word文書（縦書き・ルビ・帳票） | 「見積書をWordで作って」 |
| [xlsx-jp](skills/xlsx-jp/) | 日本語Excel帳票（¥・和暦・消費税） | 「勤怠管理表を作って」 |
| [pdf-jp](skills/pdf-jp/) | 日本語PDF（CJKフォント・縦書き） | 「請求書をPDFで出力して」 |
| [pptx-jp](skills/pptx-jp/) | 日本語PowerPoint（和風配色・承認欄） | 「プレゼン資料を作って」 |
| [internal-comms-jp](skills/internal-comms-jp/) | 社内文書（稟議書・通知・朝礼スピーチ） | 「稟議書を作って」 |

### デザイン・ワークフロー
| スキル | 内容 | トリガー例 |
|---|---|---|
| [doc-coauthoring-jp](skills/doc-coauthoring-jp/) | 文書推敲（敬語調整・構成支援） | 「この文章を推敲して」 |
| [japanese-brand-design](skills/japanese-brand-design/) | ブランドデザイン（伝統色・間・侘寂） | 「和風のブランドデザインを作って」 |
| [wa-theme-factory](skills/wa-theme-factory/) | 和風CSSテーマ（10プリセット） | 「和風テーマのCSSを作って」 |
| [skill-creator-jp](skills/skill-creator-jp/) | スキル自作ガイド | 「新しいスキルを作りたい」 |

### クリエイティブ
| スキル | 内容 | トリガー例 |
|---|---|---|
| [frontend-design-jp](skills/frontend-design-jp/) | 日本語Web設計（フォント・縦書きCSS） | 「日本語Webのフォント設定を教えて」 |
| [canvas-design-jp](skills/canvas-design-jp/) | 和風Canvas/SVG（書道・和紙） | 「桜の花びらアニメーションを作って」 |
| [algorithmic-art-jp](skills/algorithmic-art-jp/) | ジェネラティブアート（和柄・枯山水） | 「麻の葉模様を生成して」 |

### テクニカル
| スキル | 内容 | トリガー例 |
|---|---|---|
| [mcp-builder-jp](skills/mcp-builder-jp/) | MCPサーバー構築（Chatwork/freee連携） | 「MCPサーバーを作って」 |
| [webapp-testing-jp](skills/webapp-testing-jp/) | Webテスト（日本語検証・IME入力） | 「バリデーションテストを書いて」 |
| [slack-gif-creator-jp](skills/slack-gif-creator-jp/) | Slack用GIF（日本語テキスト） | 「リアクションGIFを作って」 |
| [web-artifacts-builder-jp](skills/web-artifacts-builder-jp/) | Webアーティファクト（i18n・和暦） | 「日本語のWebツールを作って」 |

## ガイド一覧

詳しくは [guides/README.md](guides/README.md) をご覧ください。

### Claude Code
- [Claude Code をはじめよう](guides/claude-code/getting-started-with-claude-code.md)
- [はじめての Agent Skill 開発](guides/claude-code/build-your-first-agent-skill.md)
- [Agent Skill ユースケース集](guides/claude-code/agent-skill-use-cases.md)
- [Agent Skill のテスト・デバッグ](guides/claude-code/agent-skill-testing-and-debugging.md)
- [日本語ドキュメント生成スキル解説](guides/claude-code/japanese-document-generation-skills.md)
- [日本語クリエイティブ・デザインスキル解説](guides/claude-code/japanese-creative-design-skills.md)
- [Obsidian デイリーノート自動化](guides/claude-code/obsidian-daily-notes-automation.md)

### GitHub
- [Git・GitHub の基本](guides/github/git-github-essentials.md)
- [GitHub Actions で自動化](guides/github/automate-with-github-actions.md)
- [GitHub Issues でタスク管理](guides/github/manage-tasks-with-github-issues.md)
