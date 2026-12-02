import sqlite3

def fetch_rows(sql):
    conn = sqlite3.connect("zepto_festive.db")
    conn.row_factory = sqlite3.Row
    rows = [dict(r) for r in conn.execute(sql).fetchall()]
    conn.close()
    return rows

# ---- write your code below this line ----
rows = fetch_rows("""
SELECT w.week_no, w.sku_id, s.category, w.units_sold, w.stockout_days, c.season
FROM weekly_sales w
JOIN skus s ON s.sku_id = w.sku_id
JOIN calendar_weeks c ON w.week_no = c.week_no
""")

def clean_values(rows, sku_id, first_week, last_week):
    return [r["units_sold"] for r in rows
            if r["sku_id"] == sku_id and first_week <= r["week_no"] <= last_week
            and r["stockout_days"] == 0]

def mean_of(values):
    return sum(values) / len(values) if values else None

sku_ids = sorted({r["sku_id"] for r in rows})
categories = {r["sku_id"]: r["category"] for r in rows}
sql_baselines = {r["sku_id"]: r["b"] for r in fetch_rows("""
SELECT sku_id, ROUND(AVG(units_sold), 2) AS b FROM weekly_sales
WHERE week_no BETWEEN 77 AND 88 AND stockout_days = 0 GROUP BY sku_id
""")}
failures = 0
lines = []
for sid in sku_ids:
    vals = clean_values(rows, sid, 77, 88)
    py = round(mean_of(vals), 2)
    sql = sql_baselines[sid]
    ok = py == sql
    if not ok: failures += 1
    lines.append(f"SKU {sid} | clean weeks {len(vals)} | baseline {py} | SQL {sql} | {'OK' if ok else 'MISMATCH'}")

season_counts = {}
for r in rows:
    season_counts.setdefault(r["season"], {"total": 0, "affected": 0})
    season_counts[r["season"]]["total"] += 1
    if r["stockout_days"] > 0:
        season_counts[r["season"]]["affected"] += 1
sql_inc = {r["season"]: r["incidence_pct"] for r in fetch_rows("""
SELECT c.season, ROUND(SUM(CASE WHEN w.stockout_days > 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS incidence_pct
FROM weekly_sales w JOIN calendar_weeks c ON w.week_no = c.week_no GROUP BY c.season
""")}
for season, counts in sorted(season_counts.items()):
    pct = round(counts["affected"] * 100.0 / counts["total"], 2)
    ok = pct == sql_inc[season]
    if not ok: failures += 1
    lines.append(f"{season} | stock-out incidence {pct}%")

uplifts = {}
for sid in sku_ids:
    pre = clean_values(rows, sid, 25, 36)
    festive = clean_values(rows, sid, 37, 40)
    if pre and festive:
        category = categories[sid]
        uplifts.setdefault(category, []).append(mean_of(festive) / mean_of(pre))
py_uplifts = {cat: round(mean_of(vals), 4) for cat, vals in uplifts.items()}
sql_uplifts = {r["category"]: round(r["u"], 4) for r in fetch_rows("""
WITH bp AS (SELECT sku_id, AVG(units_sold) AS a FROM weekly_sales WHERE week_no BETWEEN 25 AND 36 AND stockout_days = 0 GROUP BY sku_id),
fp AS (SELECT sku_id, AVG(units_sold) AS a FROM weekly_sales WHERE week_no BETWEEN 37 AND 40 AND stockout_days = 0 GROUP BY sku_id)
SELECT s.category, AVG(fp.a / bp.a) AS u FROM skus s JOIN bp ON s.sku_id = bp.sku_id JOIN fp ON s.sku_id = fp.sku_id GROUP BY s.category
""")}
for cat in sorted(py_uplifts):
    py, sql = py_uplifts[cat], sql_uplifts[cat]
    ok = abs(py - sql) < 0.0001
    if not ok: failures += 1
    lines.append(f"{cat} | uplift {py} | SQL {sql} | {'OK' if ok else 'MISMATCH'}")
lines.append("ALL CHECKS PASSED" if failures == 0 else f"CHECKS FAILED: {failures}")
print("\n".join(lines))