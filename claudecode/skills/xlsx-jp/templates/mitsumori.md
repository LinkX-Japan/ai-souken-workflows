# 見積書テンプレート（Excel / openpyxl 版）

## 概要

openpyxl で生成する見積書のセルレイアウト、数式、書式設定を定義します。A4 縦での印刷を前提とします。

## セルレイアウト

```
     A         B        C       D        E        F
  ┌────────┬────────┬──────┬──────┬───────┬────────┐
1 │                  見 積 書              │承認│確認│担当│
  ├────────┴────────┴──────┴──────┤───────┼────────┤
2 │                                      │    │    │    │
  ├──────────────────────────────┬───────┴────────┤
3 │ 見積番号: EST-YYYYMMDD-001   │ 見積日: 令和〇年〇月〇日│
  ├──────────────────────────────┴────────────────┤
4 │ 【宛先会社名】 御中                              │
  ├──────────────────────────────────────────────┤
5 │ 下記の通りお見積り申し上げます。                    │
  ├──────────────────────────────────────────────┤
6 │ 見積金額  ¥0,000,000-（税込）                    │
  ├──────────────────────────────────────────────┤
7 │                                               │
  ├────────┬────────┬──────┬──────┬───────┬────────┤
8 │ No.    │ 品名    │ 数量  │ 単位  │ 単価   │ 金額    │
  ├────────┼────────┼──────┼──────┼───────┼────────┤
9 │ 1      │        │      │      │       │        │
  ├────────┼────────┼──────┼──────┼───────┼────────┤
10│ 2      │        │      │      │       │        │
  ├────────┼────────┼──────┼──────┼───────┼────────┤
  │ ...    │        │      │      │       │        │
  ├────────┴────────┴──────┴──────┼───────┼────────┤
18│                         小計   │       │ =SUM() │
  ├───────────────────────────────┼───────┼────────┤
19│                    消費税(10%) │       │ =FLOOR()│
  ├───────────────────────────────┼───────┼────────┤
20│                         合計   │       │ =SUM() │
  ├───────────────────────────────┴───────┴────────┤
21│                                               │
  ├──────────────────────────────────────────────┤
22│ 備考:                                          │
  ├──────────────────────────────────────────────┤
23│ ・納期は受注後〇営業日を予定しております。           │
24│ ・本見積書の有効期限は発行日より30日間です。         │
  ├──────────────────────────────────────────────┤
25│ 有効期限: 令和〇年〇月〇日                        │
  ├──────────────────────────────────────────────┤
26│                                               │
27│ 【会社名】                                      │
28│ 〒000-0000 【住所】                             │
29│ TEL: 000-0000-0000  FAX: 000-0000-0000        │
30│ 担当: 【氏名】                                  │
  └──────────────────────────────────────────────┘
```

## 列幅設定

```python
column_widths = {
    'A': 6,    # No.
    'B': 30,   # 品名
    'C': 8,    # 数量
    'D': 8,    # 単位
    'E': 14,   # 単価
    'F': 16,   # 金額
}

for col_letter, width in column_widths.items():
    ws.column_dimensions[col_letter].width = width
```

## セル詳細と数式

### タイトル（A1:D1 結合）

```python
ws.merge_cells('A1:D1')
cell = ws['A1']
cell.value = '見 積 書'
cell.font = Font(name='游ゴシック', size=22, bold=True)
cell.alignment = Alignment(horizontal='center', vertical='center')
ws.row_dimensions[1].height = 40
```

### 印鑑欄（E1:F2）

```python
from openpyxl.styles import Border, Side

thin = Side(style='thin')
border = Border(left=thin, right=thin, top=thin, bottom=thin)

# ラベル行
for col, label in [(5, '承認'), (6, '確認')]:
    # E1, F1 を使い、G列は不使用にする場合は3列分必要
    # ここでは E-F の2列に収める簡略版
    pass

# 3列印鑑の場合: 別エリア（G-I列）を使用するか、E1:F1を分割
inkan_labels = ['承認', '確認', '担当']
inkan_start_col = 5  # E列
for i, label in enumerate(inkan_labels):
    # ラベル
    cell = ws.cell(row=1, column=inkan_start_col + i, value=label)
    cell.font = Font(name='游ゴシック', size=8)
    cell.alignment = Alignment(horizontal='center', vertical='center')
    cell.border = border

    # スペース
    stamp_cell = ws.cell(row=2, column=inkan_start_col + i)
    stamp_cell.border = border

ws.row_dimensions[2].height = 60
```

### 見積情報（3行目）

```python
ws.merge_cells('A3:C3')
ws['A3'] = f'見積番号: EST-{date_str}-001'
ws['A3'].font = Font(name='游ゴシック', size=10)

ws.merge_cells('D3:F3')
ws['D3'] = f'見積日: {wareki_date}'
ws['D3'].font = Font(name='游ゴシック', size=10)
ws['D3'].alignment = Alignment(horizontal='right')
```

### 宛先（4行目）

```python
ws.merge_cells('A4:F4')
ws['A4'] = '【宛先会社名】 御中'
ws['A4'].font = Font(name='游ゴシック', size=12)
```

### 見積金額（6行目・強調表示）

```python
ws.merge_cells('A6:F6')
cell = ws['A6']
cell.value = f'見積金額  ¥{total_with_tax:,}-（税込）'
cell.font = Font(name='游ゴシック', size=16, bold=True)
cell.alignment = Alignment(horizontal='left')
cell.border = Border(bottom=Side(style='double'))
```

### 明細テーブル（8行目〜）

```python
# ヘッダー行（8行目）
headers = ['No.', '品名', '数量', '単位', '単価', '金額']
header_fill = PatternFill(start_color='4472C4', end_color='4472C4', fill_type='solid')
header_font = Font(name='游ゴシック', size=10, bold=True, color='FFFFFF')

for col, header in enumerate(headers, 1):
    cell = ws.cell(row=8, column=col, value=header)
    cell.font = header_font
    cell.fill = header_fill
    cell.alignment = Alignment(horizontal='center', vertical='center')
    cell.border = border

# データ行（9行目〜17行目: 最大9明細行）
for i, item in enumerate(items):
    row = 9 + i
    ws.cell(row=row, column=1, value=i + 1).border = border                    # No.
    ws.cell(row=row, column=2, value=item['name']).border = border              # 品名
    ws.cell(row=row, column=3, value=item['quantity']).border = border          # 数量
    ws.cell(row=row, column=4, value=item['unit']).border = border              # 単位

    price_cell = ws.cell(row=row, column=5, value=item['price'])               # 単価
    price_cell.number_format = '¥#,##0'
    price_cell.border = border
    price_cell.alignment = Alignment(horizontal='right')

    amount_cell = ws.cell(row=row, column=6)                                    # 金額
    amount_cell.value = f'=C{row}*E{row}'
    amount_cell.number_format = '¥#,##0'
    amount_cell.border = border
    amount_cell.alignment = Alignment(horizontal='right')
```

### 小計・消費税・合計（18〜20行目）

```python
# 小計
last_data_row = 17  # データ行の最終行
ws.merge_cells(f'A18:E18')
ws['A18'] = '小計'
ws['A18'].alignment = Alignment(horizontal='right')
ws['A18'].font = Font(name='游ゴシック', size=10, bold=True)
ws['A18'].border = border
ws['F18'] = f'=SUM(F9:F{last_data_row})'
ws['F18'].number_format = '¥#,##0'
ws['F18'].border = border
ws['F18'].alignment = Alignment(horizontal='right')

# 消費税（10%）
ws.merge_cells('A19:E19')
ws['A19'] = '消費税（10%）'
ws['A19'].alignment = Alignment(horizontal='right')
ws['A19'].border = border
ws['F19'] = '=FLOOR(F18*0.1, 1)'
ws['F19'].number_format = '¥#,##0'
ws['F19'].border = border
ws['F19'].alignment = Alignment(horizontal='right')

# 合計
ws.merge_cells('A20:E20')
ws['A20'] = '合計'
ws['A20'].alignment = Alignment(horizontal='right')
ws['A20'].font = Font(name='游ゴシック', size=12, bold=True)
ws['A20'].border = Border(left=thin, right=thin, top=thin, bottom=Side(style='double'))
ws['F20'] = '=F18+F19'
ws['F20'].number_format = '¥#,##0'
ws['F20'].font = Font(name='游ゴシック', size=12, bold=True)
ws['F20'].border = Border(left=thin, right=thin, top=thin, bottom=Side(style='double'))
ws['F20'].alignment = Alignment(horizontal='right')
```

## 印刷設定

```python
ws.page_setup.paperSize = ws.PAPERSIZE_A4
ws.page_setup.orientation = 'portrait'
ws.page_setup.fitToWidth = 1
ws.page_setup.fitToHeight = 1
ws.sheet_properties.pageSetUpPr.fitToPage = True
ws.print_area = 'A1:F30'
```

## データ入力例

```python
items = [
    {'name': 'システム設計費', 'quantity': 1, 'unit': '式', 'price': 300000},
    {'name': 'プログラム開発費', 'quantity': 1, 'unit': '式', 'price': 800000},
    {'name': 'テスト・検証費', 'quantity': 1, 'unit': '式', 'price': 200000},
    {'name': '導入サポート費', 'quantity': 3, 'unit': '日', 'price': 50000},
    {'name': 'マニュアル作成費', 'quantity': 1, 'unit': '式', 'price': 100000},
]
```
