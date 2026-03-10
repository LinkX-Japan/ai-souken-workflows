# 見積書テンプレート（Word / python-docx 版）

## 概要

python-docx で生成する見積書の構成とレイアウトを定義します。A4 縦、横書きを前提とします。

## 文書レイアウト

```
┌────────────────────────────────────────────────────┐
│                                                    │
│                    見 積 書                          │
│                                        ┌────────┐  │
│  宛先エリア                              │印鑑欄   │  │
│  【宛先会社名】 御中                       │承認│確認│担当│
│                                        │   │   │   │
│  下記の通りお見積り申し上げます。            └────────┘  │
│                                                    │
│  見積番号: EST-YYYYMMDD-001                         │
│  見積日:   令和〇年〇月〇日                          │
│  有効期限: 発行日より30日間                           │
│                                                    │
│  ┌─────────────────────────────────────┐            │
│  │ 見積金額   ¥0,000,000-（税込）      │            │
│  └─────────────────────────────────────┘            │
│                                                    │
│  ┌──────┬────┬────┬─────┬──────┐                    │
│  │ 品名  │数量│単位│ 単価 │ 金額  │                    │
│  ├──────┼────┼────┼─────┼──────┤                    │
│  │      │    │    │      │      │                    │
│  ├──────┼────┼────┼─────┼──────┤                    │
│  │      │    │    │      │      │                    │
│  ├──────┴────┴────┴─────┼──────┤                    │
│  │              小計      │ ¥0,000│                   │
│  │          消費税(10%)   │ ¥0,000│                   │
│  │              合計      │ ¥0,000│                   │
│  └───────────────────────┴──────┘                    │
│                                                    │
│  備考:                                              │
│  ・納期は受注後〇営業日を予定しております。              │
│  ・本見積書の有効期限は発行日より30日間です。            │
│                                                    │
│  ─────────────────────────────                      │
│  【会社名】                                          │
│  【部署名】                                          │
│  〒000-0000 【住所】                                 │
│  TEL: 000-0000-0000  FAX: 000-0000-0000            │
│  担当: 【氏名】                                      │
│                                                    │
└────────────────────────────────────────────────────┘
```

## python-docx 実装ガイド

### 1. タイトル

```python
from docx.shared import Pt, Cm, Mm
from docx.enum.text import WD_ALIGN_PARAGRAPH

title = document.add_paragraph()
title.alignment = WD_ALIGN_PARAGRAPH.CENTER
run = title.add_run('見 積 書')
run.font.size = Pt(24)
run.font.name = 'Yu Mincho'
run.bold = True
```

### 2. 印鑑欄

文書右上に配置。3列2行のテーブルとして作成します。

```python
inkan_table = document.add_table(rows=2, cols=3)
inkan_table.alignment = WD_TABLE_ALIGNMENT.RIGHT

labels = ['承認', '確認', '担当']
for i, label in enumerate(labels):
    cell = inkan_table.cell(0, i)
    cell.text = label
    cell.paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.CENTER
    cell.width = Cm(2.5)

    # 印鑑スペース（高さ2.5cm）
    inkan_table.cell(1, i).height = Cm(2.5)
```

### 3. 宛先・見積情報

```python
# 宛先
document.add_paragraph('【宛先会社名】 御中')
document.add_paragraph('')
document.add_paragraph('下記の通りお見積り申し上げます。')
document.add_paragraph('')

# 見積情報
document.add_paragraph(f'見積番号: EST-{date_str}-001')
document.add_paragraph(f'見積日:   {japanese_date}')
document.add_paragraph(f'有効期限: 発行日より30日間')
```

### 4. 見積金額（強調表示）

```python
total_para = document.add_paragraph()
total_para.alignment = WD_ALIGN_PARAGRAPH.LEFT
run = total_para.add_run(f'見積金額   ¥{total_with_tax:,}-（税込）')
run.font.size = Pt(16)
run.bold = True
run.font.underline = True
```

### 5. 明細テーブル

```python
# 5列: 品名, 数量, 単位, 単価, 金額
table = document.add_table(rows=1, cols=5)
table.style = 'Table Grid'

# ヘッダー行
headers = ['品名', '数量', '単位', '単価', '金額']
for i, header in enumerate(headers):
    cell = table.rows[0].cells[i]
    cell.text = header
    cell.paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.CENTER

# 明細行の追加
for item in items:
    row = table.add_row()
    row.cells[0].text = item['name']         # 品名
    row.cells[1].text = str(item['quantity']) # 数量
    row.cells[2].text = item['unit']          # 単位
    row.cells[3].text = f'¥{item["price"]:,}'  # 単価
    row.cells[4].text = f'¥{item["price"] * item["quantity"]:,}'  # 金額

    # 数値セルは右寄せ
    for j in [1, 3, 4]:
        row.cells[j].paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.RIGHT

# 小計・消費税・合計行
subtotal = sum(item['price'] * item['quantity'] for item in items)
tax = int(subtotal * 0.10)
total = subtotal + tax

summary_data = [
    ('小計', f'¥{subtotal:,}'),
    ('消費税（10%）', f'¥{tax:,}'),
    ('合計', f'¥{total:,}'),
]

for label, value in summary_data:
    row = table.add_row()
    row.cells[0].merge(row.cells[3]).text = label
    row.cells[0].paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.RIGHT
    row.cells[4].text = value
    row.cells[4].paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.RIGHT
```

### 6. 列幅の設定

```python
from docx.shared import Cm

widths = [Cm(7), Cm(2), Cm(2), Cm(3), Cm(3.5)]
for row in table.rows:
    for i, width in enumerate(widths):
        row.cells[i].width = width
```

### 7. 備考

```python
document.add_paragraph('')
document.add_paragraph('備考:')
remarks = [
    '・納期は受注後〇営業日を予定しております。',
    '・本見積書の有効期限は発行日より30日間です。',
    '・上記金額には消費税（10%）が含まれております。',
]
for remark in remarks:
    document.add_paragraph(remark)
```

### 8. 発行元情報

```python
document.add_paragraph('─' * 30)
info_lines = [
    '【会社名】',
    '【部署名】',
    '〒000-0000 【住所】',
    'TEL: 000-0000-0000  FAX: 000-0000-0000',
    '担当: 【氏名】',
]
for line in info_lines:
    document.add_paragraph(line)
```

## データ構造（入力例）

```python
quotation_data = {
    'quotation_number': 'EST-20260304-001',
    'date': '令和8年3月4日',
    'valid_until': '令和8年4月3日',
    'client': {
        'company': '株式会社〇〇',
        'department': '総務部',
        'name': '山田太郎',
    },
    'items': [
        {'name': 'コンサルティング費用', 'quantity': 1, 'unit': '式', 'price': 500000},
        {'name': 'システム開発費', 'quantity': 1, 'unit': '式', 'price': 1200000},
        {'name': '月額保守費用（初年度）', 'quantity': 12, 'unit': '月', 'price': 50000},
    ],
    'remarks': [
        '納期は受注後30営業日を予定しております。',
        '本見積書の有効期限は発行日より30日間です。',
    ],
    'issuer': {
        'company': '株式会社サンプル',
        'department': '営業部',
        'address': '東京都千代田区丸の内1-1-1',
        'tel': '03-1234-5678',
        'fax': '03-1234-5679',
        'name': '佐藤花子',
    },
}
```
