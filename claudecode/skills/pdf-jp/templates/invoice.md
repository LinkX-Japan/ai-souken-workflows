# 請求書テンプレート（PDF / reportlab 版）

## 概要

reportlab で生成する請求書 PDF のページレイアウト、要素配置、フォントサイズを定義します。A4 縦、横書きを前提とします。

## ページレイアウト仕様

```
用紙: A4 (210mm x 297mm / 595.28pt x 841.89pt)
余白: 上25mm 下25mm 左25mm 右25mm
印刷可能領域: 160mm x 247mm
座標系: 左下原点（reportlab 標準）
```

## 要素配置図

```
 25mm                                              25mm
  ├──────────────────── 160mm ────────────────────┤

  ┌──────────────────────────────────────────────┐ ← Y=817 (上余白25mm)
  │                                              │
  │              請 求 書                          │ ← Y=790 (タイトル)
  │                                              │
  │                          ┌──────────────┐    │
  │                          │承認│確認│担当  │    │ ← Y=760 (印鑑欄)
  │                          │   │   │     │    │
  │                          └──────────────┘    │ ← Y=730
  │                                              │
  │  請求番号: INV-YYYYMMDD-001                    │ ← Y=720
  │  請求日:   令和〇年〇月〇日                      │ ← Y=706
  │  支払期限: 令和〇年〇月〇日                      │ ← Y=692
  │                                              │
  │  【宛先会社名】 御中                            │ ← Y=670
  │  【部署名】 【氏名】 様                         │ ← Y=656
  │                                              │
  │  下記の通りご請求申し上げます。                    │ ← Y=636
  │                                              │
  │  ┌──────────────────────────────────┐        │
  │  │ ご請求金額  ¥0,000,000-（税込）   │        │ ← Y=610
  │  └──────────────────────────────────┘        │
  │                                              │
  │  ┌────┬──────┬────┬────┬─────┬──────┐        │
  │  │No. │ 品名  │数量│単位│ 単価 │ 金額  │        │ ← Y=580
  │  ├────┼──────┼────┼────┼─────┼──────┤        │
  │  │ 1  │      │    │    │     │      │        │ ← Y=564
  │  ├────┼──────┼────┼────┼─────┼──────┤        │
  │  │ 2  │      │    │    │     │      │        │ ← Y=548
  │  ├────┼──────┼────┼────┼─────┼──────┤        │
  │  │ ...│      │    │    │     │      │        │
  │  ├────┴──────┴────┴────┼─────┼──────┤        │
  │  │              小計    │     │ ¥0,000│        │
  │  │          消費税(10%) │     │ ¥0,000│        │
  │  │              合計    │     │ ¥0,000│        │
  │  └─────────────────────┴─────┴──────┘        │
  │                                              │
  │  【振込先】                                    │ ← Y=380
  │  銀行名:  〇〇銀行 〇〇支店                      │
  │  種別:    普通預金                              │
  │  口座番号: 1234567                             │
  │  口座名義: カ）サンプル                          │
  │                                              │
  │  備考:                                        │ ← Y=300
  │  ・お支払期限は請求日より30日以内                  │
  │  ・振込手数料はお客様ご負担にて                    │
  │                                              │
  │  ─────────────────────────                    │
  │  【会社名】                                    │ ← Y=230
  │  〒000-0000 【住所】                           │
  │  TEL: 000-0000-0000                          │
  │  担当: 【氏名】                                │
  │  登録番号: T0000000000000                      │
  │                                              │
  └──────────────────────────────────────────────┘ ← Y=25mm (下余白)
```

## フォントサイズ仕様

| 要素 | フォント | サイズ | スタイル |
|---|---|---|---|
| タイトル「請 求 書」 | IPAexゴシック | 24pt | 太字 |
| 印鑑欄ラベル | IPAexゴシック | 8pt | 通常 |
| 請求番号・日付 | IPAexMincho | 10pt | 通常 |
| 宛先会社名 | IPAexゴシック | 14pt | 太字 |
| 宛先担当者名 | IPAex明朝 | 10pt | 通常 |
| 冒頭文 | IPAex明朝 | 10pt | 通常 |
| ご請求金額 | IPAexゴシック | 18pt | 太字、下線 |
| テーブルヘッダー | IPAexゴシック | 10pt | 太字、白文字 |
| テーブルデータ | IPAex明朝 | 10pt | 通常 |
| 小計・消費税 | IPAex明朝 | 10pt | 通常 |
| 合計 | IPAexゴシック | 12pt | 太字 |
| 振込先情報 | IPAex明朝 | 10pt | 通常 |
| 備考 | IPAex明朝 | 9pt | 通常 |
| 発行元情報 | IPAex明朝 | 10pt | 通常 |
| 登録番号 | IPAex明朝 | 9pt | 通常 |

## reportlab 実装コード

### 1. ドキュメント初期化

```python
from reportlab.pdfgen import canvas
from reportlab.lib.pagesizes import A4
from reportlab.lib.units import mm
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont

# フォント登録
pdfmetrics.registerFont(TTFont('IPAexMincho', 'ipaexm.ttf'))
pdfmetrics.registerFont(TTFont('IPAexGothic', 'ipaexg.ttf'))

c = canvas.Canvas('invoice.pdf', pagesize=A4)
width, height = A4  # 595.28, 841.89
```

### 2. タイトル

```python
c.setFont('IPAexGothic', 24)
c.drawCentredString(width / 2, height - 52 * mm, '請 求 書')
```

### 3. 印鑑欄

```python
# 印鑑欄の位置（右上）
inkan_x = width - 25 * mm - 75 * mm  # 右余白から左に75mm
inkan_y = height - 57 * mm

labels = ['承認', '確認', '担当']
box_w = 25 * mm
label_h = 8 * mm
stamp_h = 25 * mm

c.setFont('IPAexGothic', 8)
for i, label in enumerate(labels):
    x = inkan_x + i * box_w
    # ラベル枠
    c.rect(x, inkan_y, box_w, label_h)
    c.drawCentredString(x + box_w / 2, inkan_y + 2 * mm, label)
    # 印鑑スペース
    c.rect(x, inkan_y - stamp_h, box_w, stamp_h)
```

### 4. 請求情報

```python
info_x = 25 * mm
info_y = height - 82 * mm

c.setFont('IPAexMincho', 10)
c.drawString(info_x, info_y, f'請求番号: INV-{date_str}-001')
c.drawString(info_x, info_y - 14, f'請求日:   {wareki_date}')
c.drawString(info_x, info_y - 28, f'支払期限: {payment_due}')
```

### 5. 宛先

```python
client_y = info_y - 52

c.setFont('IPAexGothic', 14)
c.drawString(info_x, client_y, f'{client_company} 御中')

c.setFont('IPAexMincho', 10)
c.drawString(info_x, client_y - 16, f'{client_dept} {client_name} 様')
```

### 6. ご請求金額

```python
amount_y = client_y - 48

c.setFont('IPAexGothic', 18)
amount_text = f'ご請求金額  ¥{total_with_tax:,}-（税込）'
c.drawString(info_x, amount_y, amount_text)

# 下線
text_width = c.stringWidth(amount_text, 'IPAexGothic', 18)
c.setLineWidth(1.5)
c.line(info_x, amount_y - 3, info_x + text_width, amount_y - 3)
```

### 7. 明細テーブル

```python
from reportlab.platypus import Table, TableStyle
from reportlab.lib import colors

table_y = amount_y - 30  # テーブル開始Y座標

data = [['No.', '品名', '数量', '単位', '単価', '金額']]
for i, item in enumerate(items, 1):
    data.append([
        str(i),
        item['name'],
        str(item['quantity']),
        item['unit'],
        f'¥{item["price"]:,}',
        f'¥{item["price"] * item["quantity"]:,}',
    ])

# 小計・消費税・合計
data.append(['', '', '', '', '小計', f'¥{subtotal:,}'])
data.append(['', '', '', '', '消費税（10%）', f'¥{tax:,}'])
data.append(['', '', '', '', '合計', f'¥{total:,}'])

col_widths = [10*mm, 60*mm, 15*mm, 15*mm, 25*mm, 30*mm]
table = Table(data, colWidths=col_widths)

table.setStyle(TableStyle([
    ('FONTNAME', (0, 0), (-1, -1), 'IPAexMincho'),
    ('FONTSIZE', (0, 0), (-1, -1), 10),
    ('FONTNAME', (0, 0), (-1, 0), 'IPAexGothic'),
    ('BACKGROUND', (0, 0), (-1, 0), colors.HexColor('#4472C4')),
    ('TEXTCOLOR', (0, 0), (-1, 0), colors.white),
    ('ALIGN', (0, 0), (-1, 0), 'CENTER'),
    ('ALIGN', (2, 1), (2, -4), 'RIGHT'),
    ('ALIGN', (4, 1), (5, -1), 'RIGHT'),
    ('GRID', (0, 0), (-1, -4), 0.5, colors.black),
    ('LINEBELOW', (4, -2), (-1, -2), 0.5, colors.black),
    ('LINEBELOW', (4, -1), (-1, -1), 1.5, colors.black),
    ('FONTNAME', (4, -1), (-1, -1), 'IPAexGothic'),
    ('FONTSIZE', (4, -1), (-1, -1), 12),
    ('TOPPADDING', (0, 0), (-1, -1), 3),
    ('BOTTOMPADDING', (0, 0), (-1, -1), 3),
]))

# テーブル描画
table.wrapOn(c, width, height)
table_height = table._height
table.drawOn(c, info_x, table_y - table_height)
```

### 8. 振込先

```python
bank_y = table_y - table_height - 20 * mm

c.setFont('IPAexGothic', 11)
c.drawString(info_x, bank_y, '【振込先】')

c.setFont('IPAexMincho', 10)
bank_lines = [
    f'銀行名:   {bank_name} {branch_name}',
    f'種別:     {account_type}',
    f'口座番号: {account_number}',
    f'口座名義: {account_holder}',
]
for i, line in enumerate(bank_lines):
    c.drawString(info_x + 5 * mm, bank_y - (i + 1) * 14, line)
```

### 9. 発行元・登録番号

```python
issuer_y = bank_y - 90 * mm

c.setLineWidth(0.5)
c.line(info_x, issuer_y + 10, info_x + 80 * mm, issuer_y + 10)

c.setFont('IPAexMincho', 10)
issuer_lines = [
    company_name,
    f'〒{postal_code} {address}',
    f'TEL: {tel}  FAX: {fax}',
    f'担当: {staff_name}',
]
for i, line in enumerate(issuer_lines):
    c.drawString(info_x, issuer_y - i * 14, line)

# インボイス登録番号
c.setFont('IPAexMincho', 9)
c.drawString(info_x, issuer_y - len(issuer_lines) * 14 - 5, f'登録番号: {invoice_registration_number}')
```

### 10. 保存

```python
c.save()
```

## データ構造（入力例）

```python
invoice_data = {
    'invoice_number': 'INV-20260304-001',
    'date': '令和8年3月4日',
    'payment_due': '令和8年4月3日',
    'client': {
        'company': '株式会社〇〇',
        'department': '経理部',
        'name': '田中一郎',
    },
    'items': [
        {'name': 'Webアプリケーション開発', 'quantity': 1, 'unit': '式', 'price': 1500000},
        {'name': 'UI/UXデザイン', 'quantity': 1, 'unit': '式', 'price': 300000},
        {'name': '運用保守（月額）', 'quantity': 3, 'unit': '月', 'price': 80000},
    ],
    'bank': {
        'name': 'みずほ銀行',
        'branch': '東京中央支店',
        'type': '普通預金',
        'number': '7654321',
        'holder': 'カ）サンプルカイシャ',
    },
    'issuer': {
        'company': '株式会社サンプル',
        'postal': '100-0001',
        'address': '東京都千代田区千代田1-1-1',
        'tel': '03-1234-5678',
        'fax': '03-1234-5679',
        'name': '鈴木太郎',
        'registration': 'T1234567890123',
    },
}
```

## Platypus 版（高レベル API）との使い分け

| 方式 | 特徴 | 適用場面 |
|---|---|---|
| Canvas（低レベル） | 座標を直接指定、自由度が高い | レイアウトが固定の帳票 |
| Platypus（高レベル） | 自動的にページ分割、フロー配置 | 可変長の文書（報告書等） |

本テンプレートでは帳票のレイアウト固定のため Canvas を使用していますが、明細行が多い場合は Platypus の Table を組み合わせることを推奨します。
