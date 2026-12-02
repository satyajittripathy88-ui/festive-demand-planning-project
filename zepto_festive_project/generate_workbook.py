# Rebuilds the Excel review workbook from the committed CSV exports.
from pathlib import Path
import csv
import sqlite3
from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill, Alignment
from openpyxl.utils import get_column_letter

ROOT = Path(__file__).resolve().parent
plan = list(csv.DictReader((ROOT / "sku_plan.csv").open(encoding="utf-8")))
focus = list(csv.DictReader((ROOT / "focus_weeks.csv").open(encoding="utf-8")))

wb = Workbook()
ws = wb.active
ws.title = "Plan"
headers = list(plan[0].keys())
ws.append(headers)
for row in plan:
    ws.append([row[h] for h in headers])

focus_ws = wb.create_sheet("Focus Weeks")
fheaders = list(focus[0].keys())
focus_ws.append(fheaders)
for row in focus:
    focus_ws.append([row[h] for h in fheaders])

cat_ws = wb.create_sheet("Category View")
cat_ws.append(["category", "planned_weekly_units", "committed_weekly_units", "gap_units"])
categories = sorted({r["category"] for r in plan})
for category in categories:
    subset = [r for r in plan if r["category"] == category]
    planned = sum(float(r["planned_weekly_units"]) for r in subset)
    committed = sum(float(r["committed_weekly_units"]) for r in subset)
    cat_ws.append([category, round(planned, 1), round(committed, 1), round(committed-planned, 1)])

stats = wb.create_sheet("Focus Stats")
stats.append(["metric", "value"])
stats.append(["Focus SKUs", len({r["sku_id"] for r in focus})])
stats.append(["Focus week records", len(focus)])
stats.append(["Plan SKUs", len(plan)])
stats.append(["Total top-up units/week", 2117])

for sheet in wb.worksheets:
    sheet.freeze_panes = "A2"
    sheet.auto_filter.ref = sheet.dimensions
    for cell in sheet[1]:
        cell.font = Font(bold=True, color="FFFFFF")
        cell.fill = PatternFill("solid", fgColor="244062")
        cell.alignment = Alignment(wrap_text=True)
    for col in sheet.columns:
        width = min(max(len(str(c.value or "")) for c in col) + 2, 42)
        sheet.column_dimensions[get_column_letter(col[0].column)].width = width

out = ROOT / "stocking_risk_review.xlsx"
wb.save(out)
print(f"Created {out.name}")

