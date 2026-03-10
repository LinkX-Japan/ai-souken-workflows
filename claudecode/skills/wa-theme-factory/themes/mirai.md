# 未来テーマ — Mirai Theme

## 概要

「未来」— 日本のサイバーパンク・テクノロジー美学をモチーフにしたダークテーマです。ネオンパープルとシアンを基調に、東京の夜景や近未来的な世界観を表現します。テックスタートアップ、ゲーム、VR/AR、プログラミング関連サイトに最適です。

## CSS Custom Properties

```css
:root {
  /* カラーパレット */
  --wa-primary: #6C5CE7;
  --wa-primary-light: #8B7FF0;
  --wa-primary-dark: #5240C0;
  --wa-accent: #00CEC9;
  --wa-accent-light: #33E0DC;
  --wa-accent-dark: #009E9A;
  --wa-bg: #0F0F23;
  --wa-surface: #1A1A35;
  --wa-text: #E0E0E0;
  --wa-text-muted: #8888AA;
  --wa-border: 1px solid rgba(108, 92, 231, 0.3);
  --wa-radius: 8px;
  --wa-shadow: 0 4px 20px rgba(108, 92, 231, 0.2);

  /* タイポグラフィ */
  --wa-font-heading: "Noto Sans JP", "游ゴシック", sans-serif;
  --wa-font-body: "Noto Sans JP", "BIZ UDGothic", sans-serif;

  /* 余白 */
  --wa-spacing-sm: 8px;
  --wa-spacing-md: 16px;
  --wa-spacing-lg: 32px;
  --wa-spacing-xl: 64px;

  /* トランジション */
  --wa-transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);

  /* 背景パターン（サイバーグリッド） */
  --wa-bg-pattern:
    linear-gradient(rgba(108, 92, 231, 0.05) 1px, transparent 1px),
    linear-gradient(90deg, rgba(108, 92, 231, 0.05) 1px, transparent 1px),
    linear-gradient(180deg, #0F0F23 0%, #12122A 100%);
}
```

## Tailwind CSS 拡張設定

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        mirai: {
          50: '#F0EFFE',
          100: '#D4D0FC',
          200: '#8B7FF0',
          300: '#6C5CE7',
          400: '#5240C0',
          500: '#3D2FA0',
          600: '#1A1A35',
          700: '#12122A',
          800: '#0F0F23',
          900: '#08081A',
          cyan: '#00CEC9',
          'cyan-light': '#33E0DC',
          'cyan-dark': '#009E9A',
          neon: '#FF6B9D',
        }
      },
      fontFamily: {
        'wa-heading': ['"Noto Sans JP"', '"游ゴシック"', 'sans-serif'],
        'wa-body': ['"Noto Sans JP"', '"BIZ UDGothic"', 'sans-serif'],
      },
      borderRadius: {
        'wa': '8px',
      },
      boxShadow: {
        'wa': '0 4px 20px rgba(108, 92, 231, 0.2)',
        'wa-glow': '0 0 20px rgba(0, 206, 201, 0.3)',
      },
    }
  }
}
```

## 使用例

### ネオンカード

```css
.card-mirai {
  background-color: var(--wa-surface);
  border: var(--wa-border);
  border-radius: var(--wa-radius);
  padding: var(--wa-spacing-lg);
  transition: var(--wa-transition);
}

.card-mirai:hover {
  border-color: var(--wa-accent);
  box-shadow: 0 0 20px rgba(0, 206, 201, 0.2),
              0 4px 20px rgba(108, 92, 231, 0.15);
}

.card-mirai h3 {
  color: var(--wa-accent);
  font-weight: 600;
  letter-spacing: 0.05em;
}

.card-mirai p {
  color: var(--wa-text-muted);
  line-height: 1.8;
}
```

### ネオンボタン

```css
.btn-mirai {
  background: linear-gradient(135deg, var(--wa-primary) 0%, var(--wa-accent) 100%);
  color: #FFFFFF;
  padding: var(--wa-spacing-sm) var(--wa-spacing-lg);
  border: none;
  border-radius: var(--wa-radius);
  font-weight: 600;
  letter-spacing: 0.05em;
  transition: var(--wa-transition);
  position: relative;
  overflow: hidden;
}

.btn-mirai:hover {
  box-shadow: 0 0 30px rgba(108, 92, 231, 0.4);
  transform: translateY(-1px);
}

.btn-mirai::before {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(135deg, var(--wa-accent) 0%, var(--wa-primary) 100%);
  opacity: 0;
  transition: var(--wa-transition);
}

.btn-mirai:hover::before {
  opacity: 1;
}
```

### コードブロック

```css
.code-mirai {
  background-color: #08081A;
  border: 1px solid rgba(0, 206, 201, 0.2);
  border-radius: var(--wa-radius);
  padding: var(--wa-spacing-md);
  color: var(--wa-accent-light);
  font-family: 'JetBrains Mono', 'Fira Code', monospace;
  font-size: 0.9rem;
  line-height: 1.6;
  overflow-x: auto;
}
```

## 推奨フォント

| 用途 | フォント | ウェイト |
|---|---|---|
| 見出し | Noto Sans JP / 游ゴシック | 600, 700 |
| 本文 | Noto Sans JP / BIZ UDGothic | 400, 500 |
| 欧文見出し | Space Grotesk / Orbitron | 500, 700 |
| 欧文本文 | Inter / JetBrains Mono | 400, 500 |
| コード | JetBrains Mono / Fira Code | 400 |
