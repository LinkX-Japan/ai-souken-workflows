# 勤怠管理表テンプレート（Excel / openpyxl 版）

## 概要

openpyxl で生成する月次勤怠管理表のセルレイアウト、数式、書式設定を定義します。出勤・退勤・休憩・実働・残業の自動計算に対応します。

## セルレイアウト

```
     A      B      C        D        E      F        G      H
  ┌──────┬────┬──────┬──────┬────┬──────┬────┬──────┐
1 │              勤怠管理表                                  │
  ├──────┴────┴──────┴──────┴────┴──────┴────┴──────┤
2 │ 対象期間: 令和〇年〇月                  所属:【部署名】   │
  ├──────────────────────────────────────────────────┤
3 │ 氏名: 【氏名】                        社員番号:【番号】  │
  ├──────┬────┬──────┬──────┬────┬──────┬────┬──────┤
4 │ 日付  │曜日│出勤時刻│退勤時刻│休憩│実働時間│残業│ 備考  │
  ├──────┼────┼──────┼──────┼────┼──────┼────┼──────┤
5 │ 3/1  │ 土 │      │      │    │      │    │      │
  ├──────┼────┼──────┼──────┼────┼──────┼────┼──────┤
6 │ 3/2  │ 日 │      │      │    │      │    │      │
  ├──────┼────┼──────┼──────┼────┼──────┼────┼──────┤
7 │ 3/3  │ 月 │ 9:00 │18:00 │1:00│ 8:00 │0:00│      │
  ├──────┼────┼──────┼──────┼────┼──────┼────┼──────┤
  │ ...  │    │      │      │    │      │    │      │
  ├──────┼────┼──────┼──────┼────┼──────┼────┼──────┤
35│ 3/31 │ 火 │ 9:00 │19:30 │1:00│ 9:30 │1:30│      │
  ├──────┴────┴──────┴──────┴────┴──────┴────┴──────┤
36│                                                    │
  ├──────────────────────────────────────────────────┤
37│ 出勤日数:     〇日                                   │
38│ 総労働時間:   〇〇:〇〇                               │
39│ 総残業時間:   〇〇:〇〇                               │
40│ 有給取得日数: 〇日                                    │
41│ 遅刻回数:     〇回                                   │
  ├──────────────────────────────────────────────────┤
42│                     ┌────────────────┐              │
43│                     │承認│確認│本人     │              │
44│                     │   │   │         │              │
45│                     └────────────────┘              │
  └──────────────────────────────────────────────────┘
```

## 列幅設定

```python
column_widths = {
    'A': 10,   # 日付
    'B': 6,    # 曜日
    'C': 10,   # 出勤時刻
    'D': 10,   # 退勤時刻
    'E': 8,    # 休憩
    'F': 10,   # 実働時間
    'G': 8,    # 残業
    'H': 18,   # 備考
}

for col_letter, width in column_widths.items():
    ws.column_dimensions[col_letter].width = width
```

## 実装詳細

### 1. タイトルと基本情報

```python
from openpyxl import Workbook
from openpyxl.styles import Font, Alignment, Border, Side, PatternFill
from datetime import date, timedelta
import calendar

wb = Workbook()
ws = wb.active
ws.title = '勤怠管理表'

# タイトル
ws.merge_cells('A1:H1')
ws['A1'] = '勤怠管理表'
ws['A1'].font = Font(name='游ゴシック', size=20, bold=True)
ws['A1'].alignment = Alignment(horizontal='center', vertical='center')
ws.row_dimensions[1].height = 35

# 基本情報
ws.merge_cells('A2:D2')
ws['A2'] = f'対象期間: {wareki_year_month}'
ws['A2'].font = Font(name='游ゴシック', size=11)

ws.merge_cells('E2:H2')
ws['E2'] = '所属: 【部署名】'
ws['E2'].font = Font(name='游ゴシック', size=11)
ws['E2'].alignment = Alignment(horizontal='right')

ws.merge_cells('A3:D3')
ws['A3'] = '氏名: 【氏名】'
ws['A3'].font = Font(name='游ゴシック', size=11)

ws.merge_cells('E3:H3')
ws['E3'] = '社員番号: 【番号】'
ws['E3'].font = Font(name='游ゴシック', size=11)
ws['E3'].alignment = Alignment(horizontal='right')
```

### 2. ヘッダー行（4行目）

```python
headers = ['日付', '曜日', '出勤時刻', '退勤時刻', '休憩', '実働時間', '残業', '備考']
header_fill = PatternFill(start_color='4472C4', end_color='4472C4', fill_type='solid')
header_font = Font(name='游ゴシック', size=10, bold=True, color='FFFFFF')
thin = Side(style='thin')
border = Border(left=thin, right=thin, top=thin, bottom=thin)

for col, header in enumerate(headers, 1):
    cell = ws.cell(row=4, column=col, value=header)
    cell.font = header_font
    cell.fill = header_fill
    cell.alignment = Alignment(horizontal='center', vertical='center')
    cell.border = border

ws.row_dimensions[4].height = 25
```

### 3. 日付行の自動生成

```python
import calendar
from datetime import date

year = 2026
month = 3
days_in_month = calendar.monthrange(year, month)[1]

# 曜日の日本語変換
weekday_jp = ['月', '火', '水', '木', '金', '土', '日']

# 土日の背景色
saturday_fill = PatternFill(start_color='DAEEF3', end_color='DAEEF3', fill_type='solid')
sunday_fill = PatternFill(start_color='FDE9D9', end_color='FDE9D9', fill_type='solid')
holiday_font = Font(name='游ゴシック', size=10, color='FF0000')  # 祝日は赤字

for day in range(1, days_in_month + 1):
    row = 4 + day  # 5行目から開始
    d = date(year, month, day)
    weekday = d.weekday()  # 0=月曜, 6=日曜

    # A列: 日付
    date_cell = ws.cell(row=row, column=1, value=f'{month}/{day}')
    date_cell.alignment = Alignment(horizontal='center')
    date_cell.border = border

    # B列: 曜日
    dow_cell = ws.cell(row=row, column=2, value=weekday_jp[weekday])
    dow_cell.alignment = Alignment(horizontal='center')
    dow_cell.border = border

    # 土日の色分け
    if weekday == 5:  # 土曜
        for col in range(1, 9):
            ws.cell(row=row, column=col).fill = saturday_fill
        dow_cell.font = Font(name='游ゴシック', size=10, color='0000FF')
    elif weekday == 6:  # 日曜
        for col in range(1, 9):
            ws.cell(row=row, column=col).fill = sunday_fill
        dow_cell.font = Font(name='游ゴシック', size=10, color='FF0000')

    # C〜H列: 罫線のみ設定（データは手入力）
    for col in range(3, 9):
        ws.cell(row=row, column=col).border = border
```

### 4. 時刻フォーマット

```python
# 時刻入力セルのフォーマット
time_format = 'h:mm'

for day in range(1, days_in_month + 1):
    row = 4 + day
    # 出勤時刻 (C列)
    ws.cell(row=row, column=3).number_format = time_format
    # 退勤時刻 (D列)
    ws.cell(row=row, column=4).number_format = time_format
    # 休憩時間 (E列)
    ws.cell(row=row, column=5).number_format = time_format
    # 実働時間 (F列)
    ws.cell(row=row, column=6).number_format = '[h]:mm'
    # 残業時間 (G列)
    ws.cell(row=row, column=7).number_format = '[h]:mm'
```

### 5. 計算数式

```python
# 各日の計算式（5行目〜の例）
for day in range(1, days_in_month + 1):
    row = 4 + day

    # F列: 実働時間 = 退勤 - 出勤 - 休憩（出勤・退勤が入力されている場合のみ）
    ws.cell(row=row, column=6).value = \
        f'=IF(AND(C{row}<>"",D{row}<>""),D{row}-C{row}-E{row},"")'

    # G列: 残業時間 = 実働時間 - 8時間（8時間超過分のみ）
    ws.cell(row=row, column=7).value = \
        f'=IF(AND(F{row}<>"",F{row}>"8:00"),F{row}-"8:00","")'
```

### 6. 集計行

```python
summary_start = 4 + days_in_month + 2  # 日付行の2行下

# 出勤日数
ws.merge_cells(f'A{summary_start}:D{summary_start}')
ws[f'A{summary_start}'] = '出勤日数:'
ws[f'A{summary_start}'].font = Font(name='游ゴシック', size=11, bold=True)
ws[f'A{summary_start}'].alignment = Alignment(horizontal='right')
ws[f'E{summary_start}'] = f'=COUNTA(C5:C{4+days_in_month})'
ws[f'F{summary_start}'] = '日'

# 総労働時間
row = summary_start + 1
ws.merge_cells(f'A{row}:D{row}')
ws[f'A{row}'] = '総労働時間:'
ws[f'A{row}'].font = Font(name='游ゴシック', size=11, bold=True)
ws[f'A{row}'].alignment = Alignment(horizontal='right')
ws[f'E{row}'] = f'=SUM(F5:F{4+days_in_month})'
ws[f'E{row}'].number_format = '[h]:mm'

# 総残業時間
row = summary_start + 2
ws.merge_cells(f'A{row}:D{row}')
ws[f'A{row}'] = '総残業時間:'
ws[f'A{row}'].font = Font(name='游ゴシック', size=11, bold=True)
ws[f'A{row}'].alignment = Alignment(horizontal='right')
ws[f'E{row}'] = f'=SUM(G5:G{4+days_in_month})'
ws[f'E{row}'].number_format = '[h]:mm'

# 有給取得日数
row = summary_start + 3
ws.merge_cells(f'A{row}:D{row}')
ws[f'A{row}'] = '有給取得日数:'
ws[f'A{row}'].font = Font(name='游ゴシック', size=11, bold=True)
ws[f'A{row}'].alignment = Alignment(horizontal='right')
ws[f'E{row}'] = f'=COUNTIF(H5:H{4+days_in_month},"有給")'
ws[f'F{row}'] = '日'

# 遅刻回数
row = summary_start + 4
ws.merge_cells(f'A{row}:D{row}')
ws[f'A{row}'] = '遅刻回数:'
ws[f'A{row}'].font = Font(name='游ゴシック', size=11, bold=True)
ws[f'A{row}'].alignment = Alignment(horizontal='right')
ws[f'E{row}'] = f'=COUNTIF(H5:H{4+days_in_month},"遅刻")'
ws[f'F{row}'] = '回'
```

### 7. 印鑑欄

```python
inkan_row = summary_start + 6
inkan_labels = ['承認', '確認', '本人']
inkan_start_col = 5  # E列

for i, label in enumerate(inkan_labels):
    col = inkan_start_col + i
    cell = ws.cell(row=inkan_row, column=col, value=label)
    cell.font = Font(name='游ゴシック', size=8)
    cell.alignment = Alignment(horizontal='center', vertical='center')
    cell.border = border

    stamp_cell = ws.cell(row=inkan_row + 1, column=col)
    stamp_cell.border = border

ws.row_dimensions[inkan_row + 1].height = 60
```

## 備考欄の活用

備考欄（H列）には以下のキーワードを入力して集計に活用します：

| キーワード | 意味 | 集計対象 |
|---|---|---|
| 有給 | 有給休暇 | 有給取得日数にカウント |
| 遅刻 | 遅刻 | 遅刻回数にカウント |
| 早退 | 早退 | 必要に応じて集計 |
| 出張 | 出張 | 備考表示のみ |
| 在宅 | 在宅勤務 | 備考表示のみ |
| 休日出勤 | 休日出勤 | 備考表示のみ |

## 条件付き書式（参考）

openpyxl で条件付き書式を追加する場合：

```python
from openpyxl.formatting.rule import CellIsRule

# 残業が2時間超の場合に背景色を黄色にする
yellow_fill = PatternFill(start_color='FFFF00', end_color='FFFF00', fill_type='solid')
ws.conditional_formatting.add(
    f'G5:G{4+days_in_month}',
    CellIsRule(operator='greaterThan', formula=['"2:00"'], fill=yellow_fill)
)
```

## 印刷設定

```python
ws.page_setup.paperSize = ws.PAPERSIZE_A4
ws.page_setup.orientation = 'portrait'
ws.page_setup.fitToWidth = 1
ws.page_setup.fitToHeight = 1
ws.sheet_properties.pageSetUpPr.fitToPage = True
ws.print_area = f'A1:H{inkan_row + 2}'

# ヘッダー行を固定（スクロール時）
ws.freeze_panes = 'A5'
```
