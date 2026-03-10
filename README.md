# AI総研 Workflows

AI総研で開発・共有する業務自動化ワークフロー集です。
AIツールごとにディレクトリを分けて管理しています。

## コンテンツ

### [Claude Code](claudecode/)

Claude Code と Agent Skills を活用した日本語対応ツール・ガイド・自動化スクリプト集。

| ディレクトリ | 内容 |
|---|---|
| [guides/](claudecode/guides/) | Claude Code・Agent Skills・GitHub の解説ガイド |
| [skills/](claudecode/skills/) | 日本語対応 Agent Skills 全16スキル |
| [scripts/](claudecode/scripts/) | 業務自動化シェルスクリプト |
| [showcase/](claudecode/showcase/) | スキルで生成したサンプル・デモ |

## クイックスタート

```bash
# リポジトリをクローン
git clone https://github.com/LinkX-Japan/ai-souken-workflows.git
cd ai-souken-workflows

# Agent Skills を導入
cp -r claudecode/skills/* ~/.claude/skills/

# 自動化スクリプトを試す
chmod +x claudecode/scripts/daily-task/daily-task.sh
./claudecode/scripts/daily-task/daily-task.sh
```

## ディレクトリ構成

```
ai-souken-workflows/
├── claudecode/           # Claude Code 関連
│   ├── guides/           #   解説ガイド（Claude Code / GitHub）
│   ├── skills/           #   Agent Skills（全16スキル）
│   ├── scripts/          #   業務自動化スクリプト
│   └── showcase/         #   成果物・デモ
└── (今後他のAIツール用ディレクトリを追加)
```

## 貢献

PRを歓迎します。詳しくは [CONTRIBUTING.md](CONTRIBUTING.md) をご覧ください。

## ライセンス

MIT License

## リンク

- [AI総研](https://ai-souken.com/)
- [Claude Code 公式ドキュメント](https://docs.anthropic.com/en/docs/claude-code)
- [Anthropic Skills 公式リポジトリ](https://github.com/anthropics/skills)
