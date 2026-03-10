# 請求書テンプレート（Word / python-docx 版）

## 概要

python-docx で生成する請求書の構成とレイアウトを定義します。A4 縦、横書きを前提とします。

## 文書レイアウト

```
┌────────────────────────────────────────────────────┐
│                                                    │
│                    請 求 書                          │
│                                        ┌────────┐  │
│  宛先エリア                              │印鑑欄   │  │
│  【宛先会社名】 御中                       │承認│確認│担当│
│                                        │   │   │   │
│  下記の通りご請求申し上げます。              └────────┘  │
│                                                    │
│  請求番号: INV-YYYYMMDD-001                         │
│  請求日:   令和〇年〇月〇日                          │
│  支払期限: 令和〇年〇月〇日                          │
│                                                    │
│  ┌─────────────────────────────────────┐            │
│  │ ご請求金額   ¥0,000,000-（税込）    │            │
│  └─────────────────────────────────────┘            │
│                                                    │
│  ┌──────┬────┬────┬─────┬──────┐                    │
│  │ 品名  │数量│単位│ 単価 │ 金額  │                    │
│  ├──────┼────┼────┼─────┼──────┤                    │
│  │      │    │    │      │      │                    │
│  ├──────┴────┴────┴─────┼──────┤                    │
│  │              小計      │ ¥0,000│                   │
│  │          消費税(10%)   │ ¥0,000│                   │
│  │              合計      │ ¥0,000│                   │
│  └───────────────────────┴──────┘                    │
│                                                    │
│  【振込先】                                          │
│  銀行名:  〇〇銀行 〇〇支店                           │
│  種別:    普通預金                                    │
│  口座番号: 1234567                                   │
│  口座名義: カ）サンプル                                │
│                                                    │
│  備考:                                              │
│  ・お支払期限は請求日より30日以内でお願いいたします。     │
│  ・振込手数料はお客様ご負担にてお願いいたします。        │
│                                                    │
│  ─────────────────────────────                      │
│  【会社名】                                          │
│  〒000-0000 【住所】                                 │
│  TEL: 000-0000-0000                                │
│  担当: 【氏名】                                      │
│                                                    │
└────────────────────────────────────────────────────┘
```

## python-docx 実装ガイド

### 1. タイトル

```python
from docx.shared import Pt, Cm
from docx.enum.text import WD_ALIGN_PARAGRAPH

title = document.add_paragraph()
title.alignment = WD_ALIGN_PARAGRAPH.CENTER
run = title.add_run('請 求 書')
run.font.size = Pt(24)
run.font.name = 'Yu Mincho'
run.bold = True
```

### 2. 印鑑欄

見積書テンプレートと同一の3列2行テーブルを使用します。

```python
from docx.enum.table import WD_TABLE_ALIGNMENT

inkan_table = document.add_table(rows=2, cols=3)
inkan_table.alignment = WD_TABLE_ALIGNMENT.RIGHT

labels = ['承認', '確認', '担当']
for i, label in enumerate(labels):
    cell = inkan_table.cell(0, i)
    cell.text = label
    cell.paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.CENTER
    cell.width = Cm(2.5)
    inkan_table.cell(1, i).height = Cm(2.5)
```

### 3. 宛先・請求情報

```python
# 宛先
document.add_paragraph('【宛先会社名】 御中')
document.add_paragraph('')
document.add_paragraph('下記の通りご請求申し上げます。')
document.add_paragraph('')

# 請求情報
document.add_paragraph(f'請求番号: INV-{date_str}-001')
document.add_paragraph(f'請求日:   {japanese_date}')
document.add_paragraph(f'支払期限: {payment_due_date}')
```

### 4. ご請求金額（強調表示）

```python
total_para = document.add_paragraph()
total_para.alignment = WD_ALIGN_PARAGRAPH.LEFT
run = total_para.add_run(f'ご請求金額   ¥{total_with_tax:,}-（税込）')
run.font.size = Pt(16)
run.bold = True
run.font.underline = True
```

### 5. 明細テーブル

```python
table = document.add_table(rows=1, cols=5)
table.style = 'Table Grid'

headers = ['品名', '数量', '単位', '単価', '金額']
for i, header in enumerate(headers):
    cell = table.rows[0].cells[i]
    cell.text = header
    cell.paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.CENTER

# 明細行
for item in items:
    row = table.add_row()
    row.cells[0].text = item['name']
    row.cells[1].text = str(item['quantity'])
    row.cells[2].text = item['unit']
    row.cells[3].text = f'¥{item["price"]:,}'
    row.cells[4].text = f'¥{item["price"] * item["quantity"]:,}'
    for j in [1, 3, 4]:
        row.cells[j].paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.RIGHT

# 小計・消費税・合計
subtotal = sum(item['price'] * item['quantity'] for item in items)
tax = int(subtotal * 0.10)
total = subtotal + tax

for label, value in [('小計', subtotal), ('消費税（10%）', tax), ('合計', total)]:
    row = table.add_row()
    row.cells[0].merge(row.cells[3]).text = label
    row.cells[0].paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.RIGHT
    row.cells[4].text = f'¥{value:,}'
    row.cells[4].paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.RIGHT
```

### 6. 振込先情報

```python
document.add_paragraph('')
p = document.add_paragraph()
run = p.add_run('【振込先】')
run.bold = True

bank_info = [
    f'銀行名:   {bank_name} {branch_name}',
    f'種別:     {account_type}',
    f'口座番号: {account_number}',
    f'口座名義: {account_holder}',
]
for line in bank_info:
    document.add_paragraph(line)
```

### 7. 備考・注意事項

```python
document.add_paragraph('')
document.add_paragraph('備考:')
remarks = [
    '・お支払期限は請求日より30日以内でお願いいたします。',
    '・振込手数料はお客様ご負担にてお願いいたします。',
    '・ご不明な点がございましたら、下記担当者までご連絡ください。',
]
for remark in remarks:
    document.add_paragraph(remark)
```

### 8. 発行元情報

```python
document.add_paragraph('─' * 30)
info_lines = [
    '【会社名】',
    '〒000-0000 【住所】',
    'TEL: 000-0000-0000  FAX: 000-0000-0000',
    '担当: 【氏名】',
]
for line in info_lines:
    document.add_paragraph(line)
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
        {'name': 'Webサイト制作費', 'quantity': 1, 'unit': '式', 'price': 800000},
        {'name': 'ドメイン取得代行費', 'quantity': 1, 'unit': '件', 'price': 5000},
        {'name': 'サーバー設定費', 'quantity': 1, 'unit': '式', 'price': 30000},
    ],
    'bank': {
        'name': '三菱UFJ銀行',
        'branch': '丸の内支店',
        'type': '普通預金',
        'number': '1234567',
        'holder': 'カ）サンプル',
    },
    'issuer': {
        'company': '株式会社サンプル',
        'address': '東京都千代田区丸の内1-1-1',
        'tel': '03-1234-5678',
        'fax': '03-1234-5679',
        'name': '佐藤花子',
    },
}
```

## 見積書テンプレートとの違い

| 項目 | 見積書 | 請求書 |
|---|---|---|
| タイトル | 見 積 書 | 請 求 書 |
| 番号接頭辞 | EST- | INV- |
| 金額表示 | 見積金額 | ご請求金額 |
| 冒頭文 | お見積り申し上げます | ご請求申し上げます |
| 有効期限 | あり | なし |
| 支払期限 | なし | あり |
| 振込先 | なし | あり |
