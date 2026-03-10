# 和紙テーマ — Washi Theme

## 概要

日本の手漉き和紙をモチーフにした、ナチュラルで有機的なテーマです。和紙のベージュ、草木染の緑、楮（こうぞ）の繊維の風合いを配色に取り入れ、手仕事の温もりと素材感を表現します。ハンドメイド、クラフト、オーガニック食品、陶芸・工芸サイトに最適です。

## CSS Custom Properties

```css
:root {
  /* カラーパレット */
  --wa-primary: #C4A882;
  --wa-primary-light: #D6C0A0;
  --wa-primary-dark: #A88C66;
  --wa-accent: #7B8F6E;
  --wa-accent-light: #98AB8C;
  --wa-accent-dark: #5E7252;
  --wa-bg: #FAF8F5;
  --wa-surface: #FFFFFF;
  --wa-text: #4A3F35;
  --wa-text-muted: #8A7E72;
  --wa-border: 1px solid #E0D8CC;
  --wa-radius: 6px;
  --wa-shadow: 0 2px 8px rgba(74, 63, 53, 0.06);

  /* タイポグラフィ */
  --wa-font-heading: "Noto Serif JP", "游明朝", serif;
  --wa-font-body: "Noto Sans JP", "游ゴシック", sans-serif;

  /* 余白 */
  --wa-spacing-sm: 12px;
  --wa-spacing-md: 24px;
  --wa-spacing-lg: 40px;
  --wa-spacing-xl: 80px;

  /* トランジション */
  --wa-transition: all 0.35s ease;

  /* 背景パターン（和紙の繊維風テクスチャ） */
  --wa-bg-pattern: linear-gradient(180deg, #FAF8F5 0%, #F5F2ED 50%, #F0ECE5 100%);
}
```

## Tailwind CSS 拡張設定

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        washi: {
          50: '#FAF8F5',
          100: '#F5F2ED',
          200: '#E8E2D8',
          300: '#D6C0A0',
          400: '#C4A882',
          500: '#A88C66',
          600: '#8A7040',
          700: '#4A3F35',
          800: '#332B22',
          900: '#1A1610',
          moss: '#7B8F6E',
          'moss-dark': '#5E7252',
          'moss-light': '#98AB8C',
        }
      },
      fontFamily: {
        'wa-heading': ['"Noto Serif JP"', '"游明朝"', 'serif'],
        'wa-body': ['"Noto Sans JP"', '"游ゴシック"', 'sans-serif'],
      },
      borderRadius: {
        'wa': '6px',
      },
      boxShadow: {
        'wa': '0 2px 8px rgba(74, 63, 53, 0.06)',
      },
    }
  }
}
```

## 使用例

### 商品カード

```css
.product-washi {
  background-color: var(--wa-surface);
  border: var(--wa-border);
  border-radius: var(--wa-radius);
  overflow: hidden;
  transition: var(--wa-transition);
}

.product-washi:hover {
  box-shadow: var(--wa-shadow);
  transform: translateY(-2px);
}

.product-washi .image-wrapper {
  background-color: var(--wa-bg);
  padding: var(--wa-spacing-md);
}

.product-washi .info {
  padding: var(--wa-spacing-md) var(--wa-spacing-lg);
}

.product-washi .name {
  font-family: var(--wa-font-heading);
  color: var(--wa-text);
  font-size: 1.1rem;
}

.product-washi .price {
  color: var(--wa-accent-dark);
  font-weight: 600;
  margin-top: var(--wa-spacing-sm);
}
```

### テクスチャ付きセクション

```css
.section-washi {
  background: var(--wa-bg-pattern);
  padding: var(--wa-spacing-xl) var(--wa-spacing-lg);
  position: relative;
}

.section-washi::before {
  content: '';
  position: absolute;
  inset: 0;
  background-image: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M0 30 Q15 28 30 30 Q45 32 60 30' stroke='%23E0D8CC' stroke-width='0.5' fill='none' opacity='0.3'/%3E%3C/svg%3E");
  pointer-events: none;
}

.section-washi h2 {
  font-family: var(--wa-font-heading);
  color: var(--wa-text);
  position: relative;
  z-index: 1;
}
```

## 推奨フォント

| 用途 | フォント | ウェイト |
|---|---|---|
| 見出し | Noto Serif JP / 游明朝 | 400, 500 |
| 本文 | Noto Sans JP / 游ゴシック | 300, 400 |
| 欧文見出し | Crimson Text | 400, 600 |
| 欧文本文 | Nunito Sans | 300, 400 |
