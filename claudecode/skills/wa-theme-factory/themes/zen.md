# 禅テーマ — Zen Theme

## 概要

禅の思想と枯山水庭園をモチーフにしたミニマリストテーマです。石のグレーと苔の緑を基調に、最大限の余白（間）を活かした静謐な空間を表現します。士業、コンサルティング、瞑想アプリ、ミニマルなポートフォリオに最適です。

## CSS Custom Properties

```css
:root {
  /* カラーパレット */
  --wa-primary: #5C5C5C;
  --wa-primary-light: #7A7A7A;
  --wa-primary-dark: #404040;
  --wa-accent: #8DB360;
  --wa-accent-light: #A8C87A;
  --wa-accent-dark: #6E8C48;
  --wa-bg: #FAFAF8;
  --wa-surface: #FFFFFF;
  --wa-text: #333333;
  --wa-text-muted: #888888;
  --wa-border: 1px solid #E0E0DE;
  --wa-radius: 2px;
  --wa-shadow: 0 1px 3px rgba(0, 0, 0, 0.06);

  /* タイポグラフィ */
  --wa-font-heading: "Noto Sans JP", "游ゴシック", sans-serif;
  --wa-font-body: "Noto Sans JP", "游ゴシック", sans-serif;

  /* 余白（禅の間を表現するため、大きめに設定） */
  --wa-spacing-sm: 16px;
  --wa-spacing-md: 32px;
  --wa-spacing-lg: 64px;
  --wa-spacing-xl: 120px;

  /* トランジション */
  --wa-transition: all 0.5s ease;

  /* 背景パターン（砂紋風の微細パターン） */
  --wa-bg-pattern: #FAFAF8;
}
```

## Tailwind CSS 拡張設定

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        zen: {
          50: '#FAFAF8',
          100: '#F0F0EE',
          200: '#E0E0DE',
          300: '#C0C0BE',
          400: '#888888',
          500: '#5C5C5C',
          600: '#404040',
          700: '#333333',
          800: '#1A1A1A',
          900: '#0D0D0D',
          moss: '#8DB360',
          'moss-dark': '#6E8C48',
        }
      },
      fontFamily: {
        'wa-heading': ['"Noto Sans JP"', '"游ゴシック"', 'sans-serif'],
        'wa-body': ['"Noto Sans JP"', '"游ゴシック"', 'sans-serif'],
      },
      borderRadius: {
        'wa': '2px',
      },
      boxShadow: {
        'wa': '0 1px 3px rgba(0, 0, 0, 0.06)',
      },
      spacing: {
        'wa-sm': '16px',
        'wa-md': '32px',
        'wa-lg': '64px',
        'wa-xl': '120px',
      }
    }
  }
}
```

## 使用例

### ミニマルカード

```css
.card-zen {
  background-color: var(--wa-surface);
  padding: var(--wa-spacing-lg);
  border-bottom: var(--wa-border);
  transition: var(--wa-transition);
}

.card-zen:hover {
  border-bottom-color: var(--wa-accent);
}

.card-zen h3 {
  font-weight: 400;
  color: var(--wa-text);
  letter-spacing: 0.08em;
  margin-bottom: var(--wa-spacing-sm);
}

.card-zen p {
  color: var(--wa-text-muted);
  line-height: 2.0;
}
```

### ナビゲーション

```css
.nav-zen {
  display: flex;
  gap: var(--wa-spacing-lg);
  padding: var(--wa-spacing-md) 0;
  border-bottom: var(--wa-border);
}

.nav-zen a {
  color: var(--wa-text-muted);
  text-decoration: none;
  font-size: 0.875rem;
  letter-spacing: 0.12em;
  transition: var(--wa-transition);
}

.nav-zen a:hover,
.nav-zen a.active {
  color: var(--wa-text);
}
```

## 推奨フォント

| 用途 | フォント | ウェイト |
|---|---|---|
| 見出し | Noto Sans JP / 游ゴシック | 300, 400 |
| 本文 | Noto Sans JP / 游ゴシック | 300, 400 |
| 欧文見出し | Inter | 300, 400 |
| 欧文本文 | Inter | 300, 400 |
