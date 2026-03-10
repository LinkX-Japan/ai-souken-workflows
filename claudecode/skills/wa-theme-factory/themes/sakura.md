# 桜テーマ — Sakura Theme

## 概要

春の桜をモチーフにした柔らかく優美なテーマです。淡いピンクを基調とし、繊細なグラデーションと温かみのある色調で、親しみやすく上品な印象を与えます。ブログ、ポートフォリオ、女性向けサービス、春のキャンペーンサイトに最適です。

## CSS Custom Properties

```css
:root {
  /* カラーパレット */
  --wa-primary: #FEDFE1;
  --wa-primary-light: #FFF0F1;
  --wa-primary-dark: #E8B4B8;
  --wa-accent: #E198B4;
  --wa-accent-light: #F0C4D4;
  --wa-accent-dark: #C97A94;
  --wa-bg: #FFF5F5;
  --wa-surface: #FFFFFF;
  --wa-text: #5B3256;
  --wa-text-muted: #8B6F87;
  --wa-border: 1px solid #F0D0D5;
  --wa-radius: 12px;
  --wa-shadow: 0 2px 12px rgba(225, 152, 180, 0.15);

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

  /* 背景パターン（桜の花びら風グラデーション） */
  --wa-bg-pattern: linear-gradient(135deg, #FFF5F5 0%, #FFF0F1 50%, #FFEEF2 100%);
}
```

## Tailwind CSS 拡張設定

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        sakura: {
          50: '#FFF5F5',
          100: '#FFF0F1',
          200: '#FEDFE1',
          300: '#F0C4D4',
          400: '#E198B4',
          500: '#C97A94',
          600: '#B05A78',
          700: '#8B3F5E',
          800: '#5B3256',
          900: '#3A1F38',
        }
      },
      fontFamily: {
        'wa-heading': ['"Noto Serif JP"', '"游明朝"', 'serif'],
        'wa-body': ['"Noto Sans JP"', '"游ゴシック"', 'sans-serif'],
      },
      borderRadius: {
        'wa': '12px',
      },
      boxShadow: {
        'wa': '0 2px 12px rgba(225, 152, 180, 0.15)',
      },
    }
  }
}
```

## 使用例

### ボタン

```css
.btn-sakura {
  background-color: var(--wa-accent);
  color: #FFFFFF;
  padding: var(--wa-spacing-sm) var(--wa-spacing-lg);
  border-radius: var(--wa-radius);
  border: none;
  font-family: var(--wa-font-body);
  transition: var(--wa-transition);
}

.btn-sakura:hover {
  background-color: var(--wa-accent-dark);
  box-shadow: var(--wa-shadow);
}
```

### カード

```css
.card-sakura {
  background-color: var(--wa-surface);
  border: var(--wa-border);
  border-radius: var(--wa-radius);
  padding: var(--wa-spacing-lg);
  box-shadow: var(--wa-shadow);
}

.card-sakura h3 {
  color: var(--wa-accent-dark);
  font-family: var(--wa-font-heading);
}
```

## 推奨フォント

| 用途 | フォント | ウェイト |
|---|---|---|
| 見出し | Noto Serif JP / 游明朝 | 500, 700 |
| 本文 | Noto Sans JP / 游ゴシック | 400, 500 |
| 欧文見出し | Cormorant Garamond | 500, 600 |
| 欧文本文 | Inter | 400, 500 |
