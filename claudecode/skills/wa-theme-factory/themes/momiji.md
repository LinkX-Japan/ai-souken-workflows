# 紅葉テーマ — Momiji Theme

## 概要

秋の紅葉をモチーフにした温かく豊かなテーマです。深い赤と金色を基調に、実りの季節の情趣を表現します。和食レストラン、旅館、秋のキャンペーン、伝統文化関連のサイトに最適です。

## CSS Custom Properties

```css
:root {
  /* カラーパレット */
  --wa-primary: #B7282E;
  --wa-primary-light: #D4494F;
  --wa-primary-dark: #8A1E22;
  --wa-accent: #E8A735;
  --wa-accent-light: #F0C060;
  --wa-accent-dark: #C48A20;
  --wa-bg: #FFF8F0;
  --wa-surface: #FFFFFF;
  --wa-text: #3C2415;
  --wa-text-muted: #7A5F4F;
  --wa-border: 1px solid #E0C8B0;
  --wa-radius: 8px;
  --wa-shadow: 0 3px 12px rgba(183, 40, 46, 0.1);

  /* タイポグラフィ */
  --wa-font-heading: "Noto Serif JP", "游明朝", serif;
  --wa-font-body: "Noto Sans JP", "游ゴシック", sans-serif;

  /* 余白 */
  --wa-spacing-sm: 8px;
  --wa-spacing-md: 16px;
  --wa-spacing-lg: 32px;
  --wa-spacing-xl: 64px;

  /* トランジション */
  --wa-transition: all 0.3s ease;

  /* 背景パターン（秋の暖色グラデーション） */
  --wa-bg-pattern: linear-gradient(180deg, #FFF8F0 0%, #FFF2E6 50%, #FFEDE0 100%);
}
```

## Tailwind CSS 拡張設定

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        momiji: {
          50: '#FFF8F0',
          100: '#FFF2E6',
          200: '#F0C060',
          300: '#E8A735',
          400: '#D4494F',
          500: '#B7282E',
          600: '#8A1E22',
          700: '#6B1518',
          800: '#3C2415',
          900: '#2A1810',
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
        'wa': '0 3px 12px rgba(183, 40, 46, 0.1)',
      },
    }
  }
}
```

## 使用例

### ヒーローセクション

```css
.hero-momiji {
  background: var(--wa-bg-pattern);
  padding: var(--wa-spacing-xl) var(--wa-spacing-lg);
  text-align: center;
}

.hero-momiji h1 {
  color: var(--wa-primary);
  font-family: var(--wa-font-heading);
  font-size: 2.5rem;
  margin-bottom: var(--wa-spacing-md);
}

.hero-momiji .accent-line {
  width: 60px;
  height: 3px;
  background-color: var(--wa-accent);
  margin: 0 auto var(--wa-spacing-lg);
}
```

### 価格カード

```css
.price-momiji {
  background-color: var(--wa-surface);
  border: var(--wa-border);
  border-radius: var(--wa-radius);
  padding: var(--wa-spacing-lg);
  text-align: center;
  transition: var(--wa-transition);
}

.price-momiji:hover {
  border-color: var(--wa-primary);
  box-shadow: var(--wa-shadow);
}

.price-momiji .price {
  color: var(--wa-primary);
  font-size: 2rem;
  font-weight: 700;
}

.price-momiji .badge {
  background-color: var(--wa-accent);
  color: #FFFFFF;
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 0.85rem;
}
```

## 推奨フォント

| 用途 | フォント | ウェイト |
|---|---|---|
| 見出し | Noto Serif JP / 游明朝 | 600, 700 |
| 本文 | Noto Sans JP / 游ゴシック | 400, 500 |
| 欧文見出し | Playfair Display | 600, 700 |
| 欧文本文 | Source Sans Pro | 400, 600 |
