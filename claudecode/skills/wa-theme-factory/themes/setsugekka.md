# 雪月花テーマ — Setsugekka Theme

## 概要

「雪月花」— 雪・月・花という日本の美の三要素をモチーフにした、清冽で雅なテーマです。シルバーブルーとソフトゴールドを基調に、冬の静寂と月光の気品を表現します。ジュエリー、ブライダル、高級ホテル、冬のギフトサイトに最適です。

## CSS Custom Properties

```css
:root {
  /* カラーパレット */
  --wa-primary: #D4E4F7;
  --wa-primary-light: #E8F0FB;
  --wa-primary-dark: #A8C4E0;
  --wa-accent: #F5E6C8;
  --wa-accent-light: #FAF0DC;
  --wa-accent-dark: #D4C4A0;
  --wa-bg: #FAFCFF;
  --wa-surface: #FFFFFF;
  --wa-text: #2C3E50;
  --wa-text-muted: #7F8C9B;
  --wa-border: 1px solid #D4E4F7;
  --wa-radius: 8px;
  --wa-shadow: 0 2px 16px rgba(212, 228, 247, 0.3);

  /* タイポグラフィ */
  --wa-font-heading: "Noto Serif JP", "游明朝", serif;
  --wa-font-body: "Noto Sans JP", "游ゴシック", sans-serif;

  /* 余白 */
  --wa-spacing-sm: 8px;
  --wa-spacing-md: 16px;
  --wa-spacing-lg: 32px;
  --wa-spacing-xl: 80px;

  /* トランジション */
  --wa-transition: all 0.4s ease;

  /* 背景パターン（月光風の微細グラデーション） */
  --wa-bg-pattern: linear-gradient(180deg, #FAFCFF 0%, #F4F8FD 40%, #F8F6F0 100%);
}
```

## Tailwind CSS 拡張設定

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        setsugekka: {
          50: '#FAFCFF',
          100: '#F4F8FD',
          200: '#E8F0FB',
          300: '#D4E4F7',
          400: '#A8C4E0',
          500: '#7FA8CC',
          600: '#5A8AB5',
          700: '#3D6E9E',
          800: '#2C3E50',
          900: '#1A2533',
          gold: '#F5E6C8',
          'gold-dark': '#D4C4A0',
        }
      },
      fontFamily: {
        'wa-heading': ['"Noto Serif JP"', '"游明朝"', 'serif'],
        'wa-body': ['"Noto Sans JP"', '"游ゴシック"', 'sans-serif'],
      },
      borderRadius: {
        'wa': '8px',
      },
      boxShadow: {
        'wa': '0 2px 16px rgba(212, 228, 247, 0.3)',
      },
    }
  }
}
```

## 使用例

### ギャラリーカード

```css
.gallery-setsugekka {
  background-color: var(--wa-surface);
  border: var(--wa-border);
  border-radius: var(--wa-radius);
  overflow: hidden;
  transition: var(--wa-transition);
}

.gallery-setsugekka:hover {
  box-shadow: var(--wa-shadow);
  transform: translateY(-2px);
}

.gallery-setsugekka .caption {
  padding: var(--wa-spacing-md) var(--wa-spacing-lg);
  color: var(--wa-text);
  font-family: var(--wa-font-heading);
}

.gallery-setsugekka .meta {
  color: var(--wa-text-muted);
  font-size: 0.875rem;
}
```

### ヘッダー装飾

```css
.header-setsugekka {
  background: var(--wa-bg-pattern);
  padding: var(--wa-spacing-xl) var(--wa-spacing-lg);
  text-align: center;
  position: relative;
}

.header-setsugekka h1 {
  font-family: var(--wa-font-heading);
  color: var(--wa-text);
  font-weight: 500;
  letter-spacing: 0.1em;
}

.header-setsugekka .gold-accent {
  color: var(--wa-accent-dark);
  border-bottom: 1px solid var(--wa-accent);
  display: inline-block;
  padding-bottom: 4px;
}
```

## 推奨フォント

| 用途 | フォント | ウェイト |
|---|---|---|
| 見出し | Noto Serif JP / 游明朝 | 400, 500 |
| 本文 | Noto Sans JP / 游ゴシック | 300, 400 |
| 欧文見出し | Cormorant Garamond | 400, 500 |
| 欧文本文 | Lato | 300, 400 |
