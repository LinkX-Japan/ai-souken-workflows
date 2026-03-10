# 浮世絵テーマ — Ukiyo-e Theme

## 概要

江戸時代の浮世絵版画をモチーフにした大胆で芸術的なテーマです。北斎ブルー、朱赤、和紙のベージュを基調に、木版画特有のコントラストと力強さを表現します。アートギャラリー、文化施設、デザインスタジオ、和風エンターテインメントサイトに最適です。

## CSS Custom Properties

```css
:root {
  /* カラーパレット */
  --wa-primary: #1B4B8A;
  --wa-primary-light: #2D6BB8;
  --wa-primary-dark: #123462;
  --wa-accent: #C62828;
  --wa-accent-light: #E04545;
  --wa-accent-dark: #961E1E;
  --wa-bg: #F5F0E0;
  --wa-surface: #FAF7EE;
  --wa-text: #2C2416;
  --wa-text-muted: #6B5D4A;
  --wa-border: 2px solid #2C2416;
  --wa-radius: 2px;
  --wa-shadow: 3px 3px 0px rgba(44, 36, 22, 0.2);

  /* タイポグラフィ */
  --wa-font-heading: "Noto Serif JP", "游明朝", serif;
  --wa-font-body: "Noto Sans JP", "游ゴシック", sans-serif;

  /* 余白 */
  --wa-spacing-sm: 8px;
  --wa-spacing-md: 16px;
  --wa-spacing-lg: 32px;
  --wa-spacing-xl: 64px;

  /* トランジション */
  --wa-transition: all 0.2s ease;

  /* 背景パターン（和紙テクスチャ風） */
  --wa-bg-pattern: linear-gradient(180deg, #F5F0E0 0%, #F0EACD 100%);
}
```

## Tailwind CSS 拡張設定

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        ukiyoe: {
          50: '#FAF7EE',
          100: '#F5F0E0',
          200: '#E8DFC8',
          300: '#C8B890',
          400: '#2D6BB8',
          500: '#1B4B8A',
          600: '#123462',
          700: '#2C2416',
          800: '#1A1610',
          900: '#0F0C08',
          vermillion: '#C62828',
          'vermillion-light': '#E04545',
        }
      },
      fontFamily: {
        'wa-heading': ['"Noto Serif JP"', '"游明朝"', 'serif'],
        'wa-body': ['"Noto Sans JP"', '"游ゴシック"', 'sans-serif'],
      },
      borderRadius: {
        'wa': '2px',
      },
      boxShadow: {
        'wa': '3px 3px 0px rgba(44, 36, 22, 0.2)',
      },
    }
  }
}
```

## 使用例

### 浮世絵風カード

```css
.card-ukiyoe {
  background-color: var(--wa-surface);
  border: var(--wa-border);
  border-radius: var(--wa-radius);
  padding: var(--wa-spacing-lg);
  box-shadow: var(--wa-shadow);
  position: relative;
}

.card-ukiyoe::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 4px;
  height: 100%;
  background-color: var(--wa-accent);
}

.card-ukiyoe h3 {
  color: var(--wa-primary);
  font-family: var(--wa-font-heading);
  font-weight: 700;
  border-bottom: 2px solid var(--wa-primary);
  padding-bottom: var(--wa-spacing-sm);
  margin-bottom: var(--wa-spacing-md);
}
```

### 見出し装飾

```css
.heading-ukiyoe {
  font-family: var(--wa-font-heading);
  color: var(--wa-primary);
  font-size: 2rem;
  font-weight: 700;
  position: relative;
  display: inline-block;
  padding-bottom: 8px;
}

.heading-ukiyoe::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  width: 100%;
  height: 3px;
  background: linear-gradient(90deg, var(--wa-accent), var(--wa-primary));
}
```

## 推奨フォント

| 用途 | フォント | ウェイト |
|---|---|---|
| 見出し | Noto Serif JP / 游明朝 | 700, 900 |
| 本文 | Noto Sans JP / 游ゴシック | 400, 500 |
| 欧文見出し | Playfair Display | 700, 900 |
| 欧文本文 | Source Sans Pro | 400, 600 |
