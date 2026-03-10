# 祭テーマ — Matsuri Theme

## 概要

日本の祭りの活気と祝祭感をモチーフにしたエネルギッシュなテーマです。提灯の赤、金箔の金色、夜空の紺を基調に、躍動感と華やかさを表現します。イベントサイト、キャンペーンLP、飲食店、エンターテインメント系サイトに最適です。

## CSS Custom Properties

```css
:root {
  /* カラーパレット */
  --wa-primary: #E03C3C;
  --wa-primary-light: #EE6666;
  --wa-primary-dark: #B82E2E;
  --wa-accent: #FFD700;
  --wa-accent-light: #FFE44D;
  --wa-accent-dark: #CCA800;
  --wa-bg: #FFFAF0;
  --wa-surface: #FFFFFF;
  --wa-text: #1A1A2E;
  --wa-text-muted: #555566;
  --wa-border: 2px solid #E03C3C;
  --wa-radius: 8px;
  --wa-shadow: 0 4px 16px rgba(224, 60, 60, 0.15);

  /* タイポグラフィ */
  --wa-font-heading: "Noto Sans JP", "游ゴシック", sans-serif;
  --wa-font-body: "Noto Sans JP", "游ゴシック", sans-serif;

  /* 余白 */
  --wa-spacing-sm: 8px;
  --wa-spacing-md: 16px;
  --wa-spacing-lg: 32px;
  --wa-spacing-xl: 56px;

  /* トランジション */
  --wa-transition: all 0.25s ease;

  /* 背景パターン（提灯のぼんやりとした光） */
  --wa-bg-pattern: radial-gradient(ellipse at 50% 0%, rgba(255, 215, 0, 0.08) 0%, transparent 60%),
    linear-gradient(180deg, #FFFAF0 0%, #FFF5E6 100%);
}
```

## Tailwind CSS 拡張設定

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        matsuri: {
          50: '#FFFAF0',
          100: '#FFF5E6',
          200: '#FFE44D',
          300: '#FFD700',
          400: '#EE6666',
          500: '#E03C3C',
          600: '#B82E2E',
          700: '#8A2020',
          800: '#1A1A2E',
          900: '#0F0F1A',
          gold: '#FFD700',
          'gold-dark': '#CCA800',
        }
      },
      fontFamily: {
        'wa-heading': ['"Noto Sans JP"', '"游ゴシック"', 'sans-serif'],
        'wa-body': ['"Noto Sans JP"', '"游ゴシック"', 'sans-serif'],
      },
      borderRadius: {
        'wa': '8px',
      },
      boxShadow: {
        'wa': '0 4px 16px rgba(224, 60, 60, 0.15)',
      },
    }
  }
}
```

## 使用例

### バナー

```css
.banner-matsuri {
  background: linear-gradient(135deg, var(--wa-primary) 0%, var(--wa-primary-dark) 100%);
  color: #FFFFFF;
  padding: var(--wa-spacing-lg) var(--wa-spacing-xl);
  border-radius: var(--wa-radius);
  text-align: center;
  position: relative;
  overflow: hidden;
}

.banner-matsuri h2 {
  font-size: 2rem;
  font-weight: 700;
  margin-bottom: var(--wa-spacing-sm);
}

.banner-matsuri .gold-text {
  color: var(--wa-accent);
  font-weight: 700;
}

.banner-matsuri .decoration {
  position: absolute;
  top: -10px;
  right: -10px;
  width: 80px;
  height: 80px;
  background-color: var(--wa-accent);
  border-radius: 50%;
  opacity: 0.2;
}
```

### カウントダウン

```css
.countdown-matsuri {
  display: flex;
  gap: var(--wa-spacing-md);
  justify-content: center;
}

.countdown-matsuri .unit {
  background-color: var(--wa-primary);
  color: #FFFFFF;
  width: 80px;
  height: 80px;
  border-radius: var(--wa-radius);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  box-shadow: var(--wa-shadow);
}

.countdown-matsuri .unit .number {
  font-size: 2rem;
  font-weight: 700;
  color: var(--wa-accent);
}

.countdown-matsuri .unit .label {
  font-size: 0.75rem;
  opacity: 0.8;
}
```

## 推奨フォント

| 用途 | フォント | ウェイト |
|---|---|---|
| 見出し | Noto Sans JP / 游ゴシック | 700, 900 |
| 本文 | Noto Sans JP / 游ゴシック | 400, 500 |
| 欧文見出し | Montserrat | 700, 800 |
| 欧文本文 | Open Sans | 400, 600 |
