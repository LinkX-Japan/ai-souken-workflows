# 公式 Anthropic Skills 日本語リメイク ─ デザイン・クリエイティブ・開発支援スキル編

本記事は「公式 Anthropic Skills 日本語リメイク集」全16スキルのうち、**デザイン・クリエイティブ・開発支援**に該当する10スキルを解説する記事です。16スキル全体の構成や、ドキュメント・ビジネス文書スキルについては[前回記事](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/japanese-document-generation-skills.md)をご覧ください。

## デザイン・クリエイティブ・開発支援スキルの概要

前回記事で紹介した6スキル（ドキュメント・ビジネス文書系）に続き、本記事では残りの10スキルを3つのカテゴリに分けて紹介します。

| カテゴリ | スキル数 | 含まれるスキル |
|---|---|---|
| **デザインシステム** | 2 | japanese-brand-design, wa-theme-factory |
| **クリエイティブ** | 3 | frontend-design-jp, canvas-design-jp, algorithmic-art-jp |
| **開発支援** | 5 | mcp-builder-jp, webapp-testing-jp, slack-gif-creator-jp, web-artifacts-builder-jp, skill-creator-jp |

デザインシステムスキルは、日本の伝統色や間の美学にもとづいたブランド設計の指針を提供します。クリエイティブスキルは、日本語タイポグラフィから和柄パターンの生成まで、視覚表現をコードで実現します。開発支援スキルは、MCPサーバーの構築や日本語Webアプリのテスト、スキルの自作まで、開発者のワークフロー全体をカバーします。

## デザインシステムスキルの特徴（brand-design・wa-theme-factory）

### 伝統色パレットと間の美学

**japanese-brand-design** は、日本の美意識に根ざしたブランドデザインガイドラインを生成するスキルです。最大の特徴は、27色以上の伝統色を体系化したカラーパレットを備えている点です。

伝統色は以下の7カテゴリに整理されています。

| カテゴリ | 代表的な色 | HEX | 用途例 |
|---|---|---|---|
| 赤系 | 茜色（あかねいろ） | `#B7282E` | CTA、アクセント |
| 青系 | 藍色（あいいろ） | `#264348` | 企業カラー、ヘッダー |
| 緑系 | 若草色（わかくさいろ） | `#B9D08B` | エコ、ヘルスケア |
| 黄系 | 山吹色（やまぶきいろ） | `#F8B500` | ハイライト、注目要素 |
| 紫系 | 藤色（ふじいろ） | `#BAA5C8` | プレミアム、クリエイティブ |
| 無彩色系 | 墨色（すみいろ） | `#343434` | テキスト、ダークテーマ |
| 金属色 | 金色（きんいろ） | `#C9A84C` | 装飾、プレミアム |

各色には名前、HEX値、RGB値に加え、**由来・意味**と**使用シーン**が記載されています。たとえば藍色は「藍染の深い青。ジャパンブルーとして世界に知られる」という由来とともに、企業サイトのヘッダーや信頼感の演出に適しているといった具体的な指針が示されます。

配色の組み合わせ例も用途別に整理されています。

```
ビジネス: 藍色 (#264348) + 金色 (#C9A84C) + 生成り (#F5F0E8)
和モダン: 茜色 (#B7282E) + 墨色 (#343434) + 生成り (#F5F0E8)
ナチュラル: 松葉色 (#3B7960) + 亜麻色 (#D6C6AF) + 生成り (#F5F0E8)
```

さらに、四季に応じた配色セット（春/夏/秋/冬）も提供されます。

色彩に加えて、このスキルは日本のデザイン原則も定義しています。

- **間（ma）** ─ 余白を「無」ではなく「気配」として扱い、要素間の関係性を表現する積極的なデザイン要素とする考え方です。「引き算の美学」「呼吸する余白」「関係性の表現」の三原則が定められています。
- **侘寂（wabi-sabi）** ─ 不完全の美、簡素、自然さの3つの美意識をデザインに応用する指針です。非対称レイアウトや限定的な色数といった具体的なルールが示されます。

タイポグラフィについても、ゴシック体と明朝体の使い分け、日本語 + 欧文のフォントペアリング（例: Noto Sans JP + Inter）、日本語本文の推奨行間 `1.8` 〜 `2.0` といったガイドラインが含まれます。

![パレット一覧](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/jp-creative-skills/traditionalcolor.png)

### 和風CSSテーマ10種

**wa-theme-factory** は、日本の美意識にもとづいたCSSテーマを生成するスキルです。10種類のプリセットテーマを提供し、CSSカスタムプロパティと Tailwind CSS 互換の形式で出力します。

| テーマ名 | 雰囲気 | キーカラー | 推奨用途 |
|---|---|---|---|
| 桜 | 春の柔らかさ、優美 | ピンク・ラベンダー | ブログ、春キャンペーン |
| 藍染 | 伝統・信頼・誠実 | インディゴ・ブルー | コーポレートサイト |
| 紅葉 | 秋の豊穣、情趣 | レッド・ゴールド | 秋のフェア |
| 雪月花 | 冬の静寂、雅 | シルバーブルー・ゴールド | 年末年始 |
| 茶室 | 侘寂・静寂・自然 | アース・抹茶 | コンサルティング |
| 浮世絵 | 大胆・芸術・江戸 | ブルー・朱赤 | ギャラリー |
| 禅 | ミニマル・静謐 | グレー・苔緑 | 士業・金融 |
| 祭 | 活気・祝祭・躍動 | 赤・金 | イベント・キャンペーン |
| 未来 | サイバー・近未来 | ネオンパープル・シアン | テックスタートアップ |
| 和紙 | 自然・有機的・温もり | ベージュ・モスグリーン | ハンドメイド・クラフト |

各テーマはCSSカスタムプロパティの形式で出力されます。たとえば桜テーマの場合は次のようになります。

```css
[data-theme="sakura"] {
  --wa-primary: #FEDFE1;
  --wa-primary-light: #FFF0F1;
  --wa-primary-dark: #E8B4B8;
  --wa-accent: #E198B4;
  --wa-bg: #FFF5F5;
  --wa-surface: #FFFFFF;
  --wa-text: #5B3256;
  --wa-text-muted: #8B6F87;
  --wa-font-heading: "Noto Serif JP", "游明朝", serif;
  --wa-font-body: "Noto Sans JP", "游ゴシック", sans-serif;
  --wa-spacing-lg: 32px;
  --wa-radius: 12px;
  --wa-shadow: 0 2px 12px rgba(225, 152, 180, 0.15);
}
```

すべてのテーマで `--wa-primary`, `--wa-accent`, `--wa-bg` といった共通の変数名が使われるため、`data-theme` 属性の切り替えだけで簡単にテーマを変更できます。Tailwind CSS 向けの `extend` 設定も同時に出力されます。

用途別のテーマ選択ガイドは次の通りです。

| 用途 | 推奨テーマ |
|---|---|
| ビジネス | 藍染 / 茶室 / 禅 |
| カジュアル | 桜 / 祭 |
| クリエイティブ | 浮世絵 / 和紙 |
| テック | 未来 / 藍染 |
| 季節（春/夏/秋/冬） | 桜 / 祭 / 紅葉 / 雪月花 |

![パターン](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/jp-creative-skills/pattern.png)

## クリエイティブスキルの特徴（frontend-design・canvas-design・algorithmic-art）

### 日本語Webタイポグラフィ

**frontend-design-jp** は、日本語Webサイト・Webアプリケーションのフロントエンド設計を支援するスキルです。和文タイポグラフィ、縦書きCSS、フォーム処理、アクセシビリティまで幅広くカバーします。

フォントスタックは、OSごとのフォント差異を考慮した fallback 付きの定義が提供されます。

```css
/* ゴシック体（本文向け） */
font-family: "游ゴシック体", "Yu Gothic", YuGothic,
  "ヒラギノ角ゴ Pro", "Hiragino Kaku Gothic Pro",
  "Noto Sans JP", "メイリオ", Meiryo, sans-serif;

/* 明朝体（見出し・長文向け） */
font-family: "游明朝体", "Yu Mincho", YuMincho,
  "ヒラギノ明朝 Pro", "Hiragino Mincho Pro",
  "Noto Serif JP", serif;
```

行間と字間の最適値は用途ごとに整理されています。

| 用途 | line-height | letter-spacing |
|---|---|---|
| 本文（長文） | 1.8 〜 2.0 | 0.05em 〜 0.1em |
| 見出し | 1.3 〜 1.5 | 0.02em 〜 0.05em |
| UIラベル | 1.4 〜 1.6 | 0.02em |

フォント機能として、`font-feature-settings: "palt" 1`（プロポーショナル詰め）や `"halt" 1`（字幅半角詰め）の使い分けも解説されています。

そのほか、縦書きCSS（`writing-mode: vertical-rl`）、全角・半角変換処理、IME制御（`ime-mode`）、郵便番号から住所を自動入力するパターン、JIS X 8341-3 に準拠したアクセシビリティガイドライン（ルビの実装、フォントサイズ最小16px、コントラスト比）なども網羅されています。

### 和柄・書道・枯山水の生成

**canvas-design-jp** と **algorithmic-art-jp** は、日本の伝統的な視覚表現をコードで実現するスキルです。

canvas-design-jp は HTML5 Canvas と SVG を用いたグラフィック表現を支援します。

- **和風美学の原則**: 間（余白の黄金比配分）、侘寂（わずかなゆらぎの追加）、幽玄（半透明レイヤーによる奥行き）
- **書道要素**: 筆圧・速度に応じて線幅と透明度が変化する筆ストロークシミュレーション。墨の濃淡グラデーション、筆のかすれ（kasure）表現
- **テクスチャ生成**: 和紙の繊維テクスチャをノイズで手続き的に生成。金箔効果（不均一な多角形 + ゴールドグラデーション）
- **四季のモチーフ**: 桜の花びら落下アニメーション、紅葉の舞い、雪の結晶描画、花火パーティクル

algorithmic-art-jp は、伝統的な紋様をアルゴリズムで再現するジェネラティブアートスキルです。7つの代表的な和柄パターンが実装例とともに提供されます。

| 紋様名 | 基本図形 | 意味・由来 |
|---|---|---|
| 市松（いちまつ） | 正方形の交互配置 | 繁栄、途切れない連続 |
| 麻の葉（あさのは） | 六角形 + 放射線 | 魔除け、成長 |
| 青海波（せいがいは） | 同心半円の重なり | 平穏な暮らし |
| 七宝（しっぽう） | 円の交差 | 円満、調和 |
| 亀甲（きっこう） | 正六角形 | 長寿 |
| 鱗（うろこ） | 正三角形 | 厄除け |
| 矢絣（やがすり） | 平行四辺形 + 三角形 | 出戻りしない |

たとえば青海波パターンの生成コードは、同心円の波紋を行ごとに半分ずらして配置する構造になっています。

```javascript
function drawSeigaiha(ctx, startX, startY, radius, rows, cols) {
  for (let row = 0; row < rows; row++) {
    for (let col = 0; col < cols; col++) {
      const offsetX = (row % 2 === 0) ? 0 : radius;
      const x = startX + col * radius * 2 + offsetX;
      const y = startY + row * radius * 0.7;
      for (let i = 4; i > 0; i--) {
        ctx.beginPath();
        ctx.arc(x, y, radius * (i / 4), Math.PI, 0, false);
        ctx.strokeStyle = `rgba(0, 80, 150, ${0.2 + i * 0.15})`;
        ctx.stroke();
      }
    }
  }
}
```

書道シミュレーションでは、`BrushSimulator` クラスが筆圧、速度、筆の傾き、墨量をパラメータとして管理し、描画中に墨量が減少してかすれを再現する仕組みが実装されています。

枯山水ジェネレーターは、石の配置（奇数原則、不等辺三角形の構図）と砂紋パターン（石からの距離に反比例する力場で波紋が湾曲）を組み合わせて、プログラム的に庭園を生成します。

出力形式は p5.js、Canvas API、SVG の3種類に対応しています。

![和柄パターン](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/jp-creative-skills/patterncode.png)

## 開発支援スキルの特徴（mcp-builder・webapp-testing・slack-gif・web-artifacts・skill-creator）

### 日本のSaaS連携とテスト

**mcp-builder-jp** は、MCP（Model Context Protocol）サーバーの設計・構築を支援するスキルです。MCPサーバーは、LLM が外部ツールやデータソースにアクセスするための標準プロトコルであり、以下の構成要素を持ちます。

| 要素 | 説明 |
|---|---|
| **Tools** | LLMが呼び出せる関数（API操作、データ取得） |
| **Resources** | LLMが読み取れるデータソース（ファイル、DB） |
| **Prompts** | 再利用可能なプロンプトテンプレート |

日本で広く使われるビジネスAPIとの連携例が実装コード付きで提供されます。

- **Chatwork API** ─ メッセージ送信、ルーム情報取得
- **Backlog API** ─ 課題の作成・更新・検索、Wiki編集
- **freee会計 API** ─ 取引の登録・検索、請求書作成
- **kintone API** ─ レコードの取得・登録・更新

プロジェクト構成テンプレートも用意されており、`src/tools/` にAPI別のツール定義、`src/resources/` にリソース定義を配置する構造になっています。コメント・ドキュメント・エラーメッセージはすべて日本語で記述するルールが定められています。

**webapp-testing-jp** は、日本語Webアプリ特有のテスト観点を網羅したテスト支援スキルです。

日本語固有のテスト項目として、以下がカバーされています。

- **全角・半角混在テスト**: 全角英数字の半角変換、半角カタカナの全角変換、混在文字列の正規化
- **文字コードテスト**: UTF-8処理、Shift_JIS変換、サロゲートペア文字の扱い
- **日本語バリデーション**: 電話番号（03-xxxx-xxxx, 090-xxxx-xxxx）、郵便番号（xxx-xxxx）、全角カタカナ
- **IME入力テスト**: `compositionstart` / `compositionend` イベント前後のバリデーション挙動

テストケースの命名は「条件 → 期待結果」の形式が推奨されます。

```typescript
describe("郵便番号入力フォーム", () => {
  test("正しい形式の郵便番号を入力すると住所が自動補完される", () => { });
  test("不正な形式の場合はエラーメッセージが表示される", () => { });
});
```

テストツールとして Playwright（E2E）、Vitest / Jest（ユニット・統合）の設定例が含まれます。ロケール設定は `locale: "ja-JP"`, `timezoneId: "Asia/Tokyo"` が標準です。

**slack-gif-creator-jp** は、Slack用のアニメーションGIFを日本語テキスト付きで作成するスキルです。ImageMagick や gifski を用いた日本語フォント指定、文字送りアニメーション、フェードインなどのテキストアニメーションパターンを提供します。和風リアクションGIFのアイデアとして、お辞儀（感謝）、花丸（承認）、了解（押印アニメ）、桜の花びらが舞うテキストアニメ（感謝）といったパターンが用意されています。Slackカスタム絵文字の推奨仕様は 128x128px、256KB以下、10〜15fps です。

**web-artifacts-builder-jp** は、単一HTMLファイルで完結するWebアーティファクトの構築を支援するスキルです。日本語UI向けのコンポーネントとして、和暦日付ピッカー（`Intl.DateTimeFormat` + `ja-JP-u-ca-japanese`）、都道府県セレクター（地域ごとの `optgroup`）、郵便番号検索（zipcloud API連携）、ふりがな自動入力（`compositionupdate` イベント）が提供されます。i18n設定（`lang="ja"`, OGP日本語設定）や Google Fonts の Noto Sans JP 読み込み方法も含まれます。

### スキル自作ガイド

**skill-creator-jp** は、新しい Agent Skill を日本語で作成するためのガイドスキルです。SKILL.md のテンプレート生成、日本語トリガーキーワードの設計、スキルの評価方法を体系的に解説します。

`description` フィールドの設計が最も重要なポイントです。推奨パターンは次の通りです。

```yaml
description: >-
  [英語で機能を1〜2文で説明].
  Triggers on requests for [日本語キーワードをカンマ区切りで列挙].
```

英語の説明文を主体とし、末尾に日本語のトリガーキーワードを5〜10個含めます。キーワードには、ユーザーが実際に使う動詞（作って、書いて、生成して）や、漢字・ひらがな両方の表記、略称・通称（報連相、週報）を含めることが推奨されます。

スキルの品質は7点のチェックリストで評価します。

| # | 評価項目 | 確認内容 |
|---|---|---|
| 1 | トリガーの正確性 | 想定するプロンプトで呼び出されるか |
| 2 | 出力の品質 | 日本語として自然で実用的か |
| 3 | 敬語の正確性 | 敬語の使い分けが正しいか |
| 4 | テンプレートの実用性 | そのまま業務に使えるか |
| 5 | プレースホルダー | 未確定項目が【】で明示されているか |
| 6 | ファイルサイズ | 100〜130行の適正範囲か |
| 7 | 参照の整合性 | 外部ファイルへのリンクが正しいか |

本文は100〜130行を目安とし、「概要」「ルール・ガイドライン」「テンプレート」「確認事項」の4セクション構成が標準です。既存の日本語スキルを参考例として活用することも推奨されています。

## デザイン・開発支援スキルのユースケース

### 和風Webサイトの構築

複数のスキルを組み合わせることで、和風Webサイトのデザインシステムを一貫して構築できます。以下のようなワークフローが想定されます。

**ステップ 1: カラーパレットの設計**

プロンプト:「和風のブランドカラーを提案して」

japanese-brand-design が発動し、伝統色パレットから業種・ターゲットに合わせた配色を提案します。たとえばコンサルティング企業であれば、藍色 + 金色 + 生成りの組み合わせが提案されます。

**ステップ 2: CSSテーマの生成**

プロンプト:「藍染テーマのCSSを生成して」

wa-theme-factory が発動し、藍染テーマのCSSカスタムプロパティと Tailwind CSS 設定を出力します。`--wa-primary`, `--wa-accent`, `--wa-bg` などの変数がすぐに使える状態で提供されます。

**ステップ 3: タイポグラフィの設定**

プロンプト:「日本語フォントの設定を教えて」

frontend-design-jp が発動し、游ゴシック → ヒラギノ → Noto Sans JP のフォントスタック、行間 `1.8`、`font-feature-settings: "palt" 1` などの設定を提供します。

この3ステップで、カラー・テーマ・タイポグラフィの3要素が揃った和風デザインシステムが完成します。

![webサイト例](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/jp-creative-skills/patterncode.png)

### 和柄パターンの生成

プロンプト:「麻の葉模様をSVGで生成して」

algorithmic-art-jp が発動し、正六角形と放射線の組み合わせによる麻の葉パターンのコードを生成します。出力形式として p5.js、Canvas API、SVG から選択でき、色やサイズのパラメータを指定できます。

canvas-design-jp と組み合わせれば、和柄パターンに季節のモチーフ（桜の花びら、紅葉）を重ねたり、和紙テクスチャや金箔効果を追加したりすることも可能です。

枯山水ジェネレーターでは、「石を5つ配置した枯山水を描画して」といったプロンプトから、石の配置アルゴリズム（奇数原則、黄金角）と砂紋パターンの生成コードが出力されます。

### MCPサーバーで業務ツール連携

プロンプト:「Chatwork用のMCPサーバーを作って」

mcp-builder-jp が発動し、以下のようなプロジェクト構成をスキャフォールディングします。

```
chatwork-mcp-server/
├── src/
│   ├── index.ts          # サーバー起動
│   ├── tools/
│   │   └── chatwork.ts   # メッセージ送信、ルーム情報取得
│   └── utils/
├── package.json
├── tsconfig.json
└── README.md
```

ツール定義には、Chatwork APIの `room_id` や `body` パラメータが日本語の `describe()` 付きで生成されます。エラーメッセージも「Chatworkへの送信に失敗しました（ステータス: 401 認証エラー）」のように日本語で出力されます。

同様に、Backlog（課題管理）、freee（会計処理）、kintone（業務アプリ）向けのMCPサーバーも同じパターンで構築できます。

## デザイン・クリエイティブ・開発支援スキルのまとめ

本記事では、日本語リメイク集16スキルのうち、デザイン・クリエイティブ・開発支援に該当する10スキルを解説しました。

- **デザインシステム**: 27色以上の伝統色パレットと間・侘寂の設計原則（brand-design）、10種の和風CSSテーマ（wa-theme-factory）
- **クリエイティブ**: 日本語フォントスタックとアクセシビリティ対応（frontend-design-jp）、書道・和紙テクスチャ・四季モチーフ（canvas-design-jp）、和柄パターンと枯山水生成（algorithmic-art-jp）
- **開発支援**: 日本のSaaS API連携のMCPサーバー構築（mcp-builder-jp）、日本語テスト観点（webapp-testing-jp）、和風リアクションGIF作成（slack-gif-creator-jp）、日本語UI部品（web-artifacts-builder-jp）、スキル自作テンプレート（skill-creator-jp）

これらのスキルに共通する特徴は、日本の美意識（伝統色、間、侘寂、和柄）がデザインの根幹に統合されている点と、日本の業務環境（Chatwork、freee、kintone）に特化した実装例が含まれている点です。

本シリーズ全体を通して、Agent Skill の基礎（[基礎ガイド](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/build-your-first-agent-skill.md)）、実践的な活用例（[ユースケースガイド](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/agent-skill-use-cases.md)）、テスト・デバッグ方法（[テスト・デバッグガイド](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/agent-skill-testing-and-debugging.md)）、そして16スキルの日本語リメイク（[ドキュメント・ビジネス文書編](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/japanese-document-generation-skills.md) + 本ガイド）を解説しました。

自分だけのスキルを作りたい方は、skill-creator-jp のテンプレートと評価チェックリストを活用してみてください。SKILL.md の書き方から日本語トリガーの設計まで、スキル作成に必要な知識がすべて含まれています。
