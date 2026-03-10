# 茶室テーマ — Chashitsu Theme

## 概要

茶道の精神と茶室の美学をモチーフにしたテーマです。土壁の温かみ、抹茶の深緑、竹の素朴さを配色に取り入れ、侘寂（わびさび）の世界観を表現します。コンサルティング、教育機関、和カフェ、マインドフルネス関連サイトに最適です。

## CSS Custom Properties

```css
:root {
  /* カラーパレット */
  --wa-primary: #8B7355;
  --wa-primary-light: #A89278;
  --wa-primary-dark: #6B573F;
  --wa-accent: #B5A642;
  --wa-accent-light: #C8BC62;
  --wa-accent-dark: #8E8230;
  --wa-bg: #F5F0E8;
  --wa-surface: #FAFAF5;
  --wa-text: #3C3028;
  --wa-text-muted: #7A6E62;
  --wa-border: 1px solid #D8CFC0;
  --wa-radius: 4px;
  --wa-shadow: 0 1px 6px rgba(60, 48, 40, 0.08);

  /* タイポグラフィ */
  --wa-font-heading: "Noto Serif JP", "游明朝", serif;
  --wa-font-body: "Noto Sans JP", "游ゴシック", sans-serif;

  /* 余白（広めに取り、間を大切に） */
  --wa-spacing-sm: 12px;
  --wa-spacing-md: 24px;
  --wa-spacing-lg: 48px;
  --wa-spacing-xl: 96px;

  /* トランジション */
  --wa-transition: all 0.4s ease;

  /* 背景パターン（土壁風テクスチャ） */
  --wa-bg-pattern: linear-gradient(180deg, #F5F0E8 0%, #F0EBE0 100%);
}
```

## Tailwind CSS 拡張設定

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        chashitsu: {
          50: '#FAFAF5',
          100: '#F5F0E8',
          200: '#E8DFD0',
          300: '#D8CFC0',
          400: '#A89278',
          500: '#8B7355',
          600: '#6B573F',
          700: '#3C3028',
          800: '#2A201A',
          900: '#1A1410',
          matcha: '#B5A642',
          'matcha-dark': '#8E8230',
        }
      },
      fontFamily: {
        'wa-heading': ['"Noto Serif JP"', '"游明朝"', 'serif'],
        'wa-body': ['"Noto Sans JP"', '"游ゴシック"', 'sans-serif'],
      },
      borderRadius: {
        'wa': '4px',
      },
      boxShadow: {
        'wa': '0 1px 6px rgba(60, 48, 40, 0.08)',
      },
      spacing: {
        'wa-sm': '12px',
        'wa-md': '24px',
        'wa-lg': '48px',
        'wa-xl': '96px',
      }
    }
  }
}
```

## 使用例

### 引用ブロック（茶掛け風）

```css
.quote-chashitsu {
  border-left: 3px solid var(--wa-accent);
  padding: var(--wa-spacing-md) var(--wa-spacing-lg);
  margin: var(--wa-spacing-lg) 0;
  background-color: var(--wa-surface);
  font-family: var(--wa-font-heading);
  font-size: 1.1rem;
  color: var(--wa-text);
  letter-spacing: 0.08em;
  line-height: 2.0;
}

.quote-chashitsu cite {
  display: block;
  margin-top: var(--wa-spacing-sm);
  color: var(--wa-text-muted);
  font-size: 0.85rem;
  font-family: var(--wa-font-body);
}
```

### セクション区切り

```css
.divider-chashitsu {
  border: none;
  height: 1px;
  background: linear-gradient(
    90deg,
    transparent 0%,
    var(--wa-primary-light) 30%,
    var(--wa-primary-light) 70%,
    transparent 100%
  );
  margin: var(--wa-spacing-xl) 0;
}
```

## 推奨フォント

| 用途 | フォント | ウェイト |
|---|---|---|
| 見出し | Noto Serif JP / 游明朝 | 400, 500 |
| 本文 | Noto Sans JP / 游ゴシック | 300, 400 |
| 欧文見出し | EB Garamond | 400, 500 |
| 欧文本文 | Source Serif Pro | 400 |
