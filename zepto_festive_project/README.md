# Zepto Festive Demand Plan — SQL, Python & Spreadsheet Review

This repository contains the connected Part A/B/C deliverables for the simulated exercise.

## Run
1. `python3 generate_data.py`
2. Run SQL files in order using SQLite 3.25+ (the database is committed).
3. Export the two SELECTs in `04_plan.sql` to the committed CSV files only if reproducing the exports.
4. `python3 cross_check.py > python_check_output.txt`
5. Open `stocking_risk_review.xlsx` in Excel/LibreOffice/Google Sheets. Formula cells are set to recalculate on open.

## Key files
- `zepto_festive.db`, `generate_data.py`: deterministic source database
- `verify.sql`, `01_` through `06_`: SQL tasks
- `sku_plan.csv`, `focus_weeks.csv`: fixed Part A exports
- `cross_check.py`, `python_check_output.txt`: independent Python checks
- `stocking_risk_review.xlsx`: Plan, Focus Weeks, Category View and Focus Stats
- `docs/decision_memo.md`: decision memo
- `ai_log.md`: AI drafting and validation log

All data are simulated for this exercise and do not describe real Zepto sales.

## Rebuild the binary deliverables

The SQLite database and Excel workbook can be recreated from the committed source files:
- `python generate_data.py` creates `zepto_festive.db`.
- Install the workbook dependency with `python -m pip install openpyxl`.
- `python generate_workbook.py` creates `stocking_risk_review.xlsx`.

A GitHub Actions workflow is included at `.github/workflows/build-deliverables.yml`. To generate and commit both binary files directly into this repository, open the **Actions** tab, select **Build database and Excel deliverables**, and click **Run workflow** on the `main` branch. The workflow commits the generated `.db` and `.xlsx` files back to the repository.
