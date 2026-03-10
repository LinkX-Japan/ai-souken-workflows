<p align="center">
  <a href="https://ai-souken.com/">
    <img src="https://ai-souken.com/logo.png" alt="AI総合研究所" width="200">
  </a>
</p>

<h1 align="center">AI総研 Workflows</h1>

<p align="center">
  <strong>AI総合研究所</strong> が提供する Claude Code Skills・ガイド・業務自動化ワークフロー集
</p>

<p align="center">
  <a href="https://creativecommons.org/licenses/by-nc/4.0/"><img src="https://img.shields.io/badge/license-CC%20BY--NC%204.0-blue.svg" alt="License: CC BY-NC 4.0"></a>
  <a href="https://ai-souken.com/"><img src="https://img.shields.io/badge/by-AI%E7%B7%8F%E5%90%88%E7%A0%94%E7%A9%B6%E6%89%80-ff6600.svg" alt="by AI総合研究所"></a>
</p>

---

## AI総合研究所について

[AI総合研究所](https://ai-souken.com/) は、企業のAI導入・DX推進を支援するプロフェッショナル集団です。本リポジトリでは、日々の業務で培ったAI活用ノウハウをオープンソースとして公開しています。

> **商用利用をご検討の方へ**: 本リポジトリは非商用ライセンス（CC BY-NC 4.0）で公開しています。商用利用をご希望の場合は [AI総合研究所](https://ai-souken.com/) までお問い合わせください。

---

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

[![License: CC BY-NC 4.0](https://licensebuttons.net/l/by-nc/4.0/88x31.png)](https://creativecommons.org/licenses/by-nc/4.0/)

本リポジトリは [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) ライセンスの下で公開されています。

- **個人利用・教育目的**: 自由にご利用いただけます（クレジット表示必須）
- **商用利用**: [AI総合研究所](https://ai-souken.com/) までお問い合わせください

## リンク

- [AI総合研究所](https://ai-souken.com/) — 企業のAI導入・DX推進を支援
- [Claude Code 公式ドキュメント](https://docs.anthropic.com/en/docs/claude-code)
- [Anthropic Skills 公式リポジトリ](https://github.com/anthropics/skills)
