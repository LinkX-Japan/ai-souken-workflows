# skills/ — 公式 Anthropic Skills 日本語リメイク集

[公式 Anthropic Skills リポジトリ](https://github.com/anthropics/skills) の全16スキルを、日本人向けにローカライズ・拡張した Agent Skills コレクションです。
公式フォーマットに準拠しつつ、日本語フォント・敬語・帳票・和風デザインなど日本固有の要件を組み込んでいます。

## スキル一覧（16スキル）

### ドキュメント生成

| # | スキル | 元スキル | 説明 | トリガー例 |
|---|---|---|---|---|
| 1 | **[docx-jp](docx-jp/)** | docx | 日本語Word文書生成（縦書き・ルビ・印鑑欄・帳票テンプレート） | 「見積書をWordで作って」 |
| 2 | **[xlsx-jp](xlsx-jp/)** | xlsx | 日本語Excel帳票生成（通貨¥・和暦・消費税・勤怠管理） | 「見積書をExcelで作って」 |
| 3 | **[pdf-jp](pdf-jp/)** | pdf | 日本語PDF生成（CJKフォント埋め込み・縦書き・OCR連携） | 「請求書をPDFで出力して」 |
| 4 | **[pptx-jp](pptx-jp/)** | pptx | 日本語PowerPoint資料作成（和風配色・承認欄・縦書き） | 「プレゼン資料を作って」 |
| 5 | **[internal-comms-jp](internal-comms-jp/)** | internal-comms | 社内文書作成（稟議書・社内通知・回覧・朝礼スピーチ・異動挨拶） | 「稟議書を作って」 |

### デザイン・ワークフロー

| # | スキル | 元スキル | 説明 | トリガー例 |
|---|---|---|---|---|
| 6 | **[doc-coauthoring-jp](doc-coauthoring-jp/)** | doc-coauthoring | 日本語文書の共同編集・推敲支援（敬語調整・起承転結・PREP） | 「この文章を推敲して」 |
| 7 | **[japanese-brand-design](japanese-brand-design/)** | brand-guidelines | ブランドデザインガイドライン（伝統色・間・侘寂・タイポグラフィ） | 「和風のブランドデザインを作って」 |
| 8 | **[wa-theme-factory](wa-theme-factory/)** | theme-factory | 和風CSSテーマ生成（桜・藍染・紅葉など10プリセット） | 「和風テーマのCSSを作って」 |
| 9 | **[skill-creator-jp](skill-creator-jp/)** | skill-creator | 日本語Agent Skillの新規作成ガイド（トリガー設計・テンプレート） | 「新しいスキルを作りたい」 |

### クリエイティブ

| # | スキル | 元スキル | 説明 | トリガー例 |
|---|---|---|---|---|
| 10 | **[frontend-design-jp](frontend-design-jp/)** | frontend-design | 日本語Webフロントエンド設計（タイポグラフィ・縦書きCSS・フォーム） | 「日本語Webのフォント設定を教えて」 |
| 11 | **[canvas-design-jp](canvas-design-jp/)** | canvas-design | 和風Canvas/SVGデザイン（書道・和紙テクスチャ・四季モチーフ） | 「桜の花びらアニメーションを作って」 |
| 12 | **[algorithmic-art-jp](algorithmic-art-jp/)** | algorithmic-art | アルゴリズミック・ジェネラティブアート（和柄・書道・枯山水） | 「麻の葉模様を生成して」 |

### テクニカル（簡易版）

| # | スキル | 元スキル | 説明 | トリガー例 |
|---|---|---|---|---|
| 13 | **[mcp-builder-jp](mcp-builder-jp/)** | mcp-builder | MCPサーバー構築支援（Chatwork/Backlog/freee連携） | 「MCPサーバーを作って」 |
| 14 | **[webapp-testing-jp](webapp-testing-jp/)** | webapp-testing | Webアプリテスト支援（日本語テキスト検証・IME入力テスト） | 「日本語のバリデーションテストを書いて」 |
| 15 | **[slack-gif-creator-jp](slack-gif-creator-jp/)** | slack-gif-creator | Slack用GIF作成（日本語テキスト・和風リアクション） | 「Slack用のリアクションGIFを作って」 |
| 16 | **[web-artifacts-builder-jp](web-artifacts-builder-jp/)** | web-artifacts-builder | Webアーティファクト構築（日本語UI・i18n・和暦ピッカー） | 「日本語のWebツールを作って」 |

## 使い方

### Claude Code に登録する

```bash
# リポジトリ内の skills/ ディレクトリを Claude Code のスキルとして追加
claude skill add ./skills/docx-jp
```

### スキルの呼び出し

スキルは Claude Code が文脈から自動的に判断して使用します。
各スキルの「トリガー例」のようなプロンプトを入力すると、対応するスキルが適用されます。

## SKILL.md フォーマット

各スキルは以下の構成に従います：

```yaml
---
name: skill-name          # 英語・小文字・ハイフン区切り
description: English description + 日本語キーワード
---

# 本文（日本語で記述）
```

## ディレクトリ構成

```
skills/
├── README.md
├── docx-jp/                   # 日本語Word文書生成
│   ├── SKILL.md
│   └── templates/
│       ├── mitsumori.md
│       └── seikyusho.md
├── xlsx-jp/                   # 日本語Excel帳票生成
│   ├── SKILL.md
│   └── templates/
│       ├── mitsumori.md
│       └── kintai.md
├── pdf-jp/                    # 日本語PDF生成
│   ├── SKILL.md
│   └── templates/
│       └── invoice.md
├── pptx-jp/                   # 日本語PowerPoint資料作成
│   ├── SKILL.md
│   └── templates/
│       └── business-deck.md
├── internal-comms-jp/         # 社内文書・コミュニケーション
│   ├── SKILL.md
│   └── examples/
│       ├── ringi.md
│       ├── shanai-tsuchi.md
│       └── jinji-aisatsu.md
├── doc-coauthoring-jp/        # 日本語文書 共同編集・推敲
│   └── SKILL.md
├── japanese-brand-design/     # 日本語ブランドデザイン
│   ├── SKILL.md
│   └── palettes/
│       └── traditional-colors.md
├── wa-theme-factory/          # 和風CSSテーマ生成
│   ├── SKILL.md
│   └── themes/
│       ├── sakura.md
│       ├── aizome.md
│       ├── momiji.md
│       ├── setsugekka.md
│       ├── chashitsu.md
│       ├── ukiyoe.md
│       ├── zen.md
│       ├── matsuri.md
│       ├── mirai.md
│       └── washi.md
├── skill-creator-jp/          # 日本語スキル作成ガイド
│   └── SKILL.md
├── frontend-design-jp/        # 日本語Webフロントエンド設計
│   └── SKILL.md
├── canvas-design-jp/          # 和風Canvas/SVGデザイン
│   └── SKILL.md
├── algorithmic-art-jp/        # アルゴリズミック・ジェネラティブアート
│   └── SKILL.md
├── mcp-builder-jp/            # MCPサーバー構築支援
│   └── SKILL.md
├── webapp-testing-jp/         # Webアプリテスト支援
│   └── SKILL.md
├── slack-gif-creator-jp/      # Slack用GIF作成
│   └── SKILL.md
└── web-artifacts-builder-jp/  # Webアーティファクト構築
    └── SKILL.md
```
