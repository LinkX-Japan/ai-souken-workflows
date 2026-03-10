# 藍染テーマ — Aizome Theme

## 概要

日本の伝統的な藍染をモチーフにしたテーマです。深いインディゴブルーを基調に、清潔感とプロフェッショナルな印象を与えます。コーポレートサイト、ビジネスアプリケーション、SaaS ダッシュボードに最適です。

## CSS Custom Properties

```css
:root {
  /* カラーパレット */
  --wa-primary: #264348;
  --wa-primary-light: #3A6B73;
  --wa-primary-dark: #1A2F33;
  --wa-accent: #2B618F;
  --wa-accent-light: #4A8ABF;
  --wa-accent-dark: #1E4566;
  --wa-bg: #F0F4F8;
  --wa-surface: #FFFFFF;
  --wa-text: #1A2A3A;
  --wa-text-muted: #5A6D7E;
  --wa-border: 1px solid #C8D6E0;
  --wa-radius: 6px;
  --wa-shadow: 0 2px 8px rgba(38, 67, 72, 0.12);

  /* タイポグラフィ */
  --wa-font-heading: "Noto Sans JP", "游ゴシック", sans-serif;
  --wa-font-body: "Noto Sans JP", "BIZ UDGothic", sans-serif;

  /* 余白 */
  --wa-spacing-sm: 8px;
  --wa-spacing-md: 16px;
  --wa-spacing-lg: 32px;
  --wa-spacing-xl: 64px;

  /* トランジション */
  --wa-transition: all 0.2s ease;

  /* 背景パターン（藍のグラデーション） */
  --wa-bg-pattern: linear-gradient(180deg, #F0F4F8 0%, #E8EEF4 100%);
}
```

## Tailwind CSS 拡張設定

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        aizome: {
          50: '#F0F4F8',
          100: '#E0E8F0',
          200: '#C8D6E0',
          300: '#8AAEC0',
          400: '#4A8ABF',
          500: '#2B618F',
          600: '#264348',
          700: '#1E4566',
          800: '#1A2A3A',
          900: '#0F1A24',
        }
      },
      fontFamily: {
        'wa-heading': ['"Noto Sans JP"', '"游ゴシック"', 'sans-serif'],
        'wa-body': ['"Noto Sans JP"', '"BIZ UDGothic"', 'sans-serif'],
      },
      borderRadius: {
        'wa': '6px',
      },
      boxShadow: {
        'wa': '0 2px 8px rgba(38, 67, 72, 0.12)',
      },
    }
  }
}
```

## 使用例

### ナビゲーション

```css
.nav-aizome {
  background-color: var(--wa-primary);
  color: #FFFFFF;
  padding: var(--wa-spacing-md) var(--wa-spacing-lg);
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.nav-aizome a {
  color: #C8D6E0;
  text-decoration: none;
  transition: var(--wa-transition);
}

.nav-aizome a:hover {
  color: #FFFFFF;
}
```

### データテーブル

```css
.table-aizome {
  width: 100%;
  border-collapse: collapse;
}

.table-aizome th {
  background-color: var(--wa-primary);
  color: #FFFFFF;
  padding: var(--wa-spacing-sm) var(--wa-spacing-md);
  text-align: left;
  font-weight: 600;
}

.table-aizome td {
  padding: var(--wa-spacing-sm) var(--wa-spacing-md);
  border-bottom: var(--wa-border);
}

.table-aizome tr:hover {
  background-color: var(--wa-primary-light);
  background-color: rgba(38, 67, 72, 0.04);
}
```

## 推奨フォント

| 用途 | フォント | ウェイト |
|---|---|---|
| 見出し | Noto Sans JP / 游ゴシック | 600, 700 |
| 本文 | Noto Sans JP / BIZ UDGothic | 400, 500 |
| 欧文見出し | Inter / Helvetica Neue | 600, 700 |
| 欧文本文 | Inter / Roboto | 400, 500 |
