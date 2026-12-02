-- (a) INNER JOIN category totals; retain categories above 300,000 units
SELECT s.category, SUM(w.units_sold) AS total_units,
       SUM(w.stockout_days) AS total_stockout_days
FROM weekly_sales w INNER JOIN skus s ON w.sku_id = s.sku_id
GROUP BY s.category
HAVING SUM(w.units_sold) > 300000
ORDER BY total_units DESC;
-- (b) LEFT JOIN: include SKU 21 with zero sales weeks
SELECT s.sku_id, s.sku_name, COUNT(w.week_no) AS sku_weeks
FROM skus s LEFT JOIN weekly_sales w ON s.sku_id = w.sku_id
GROUP BY s.sku_id, s.sku_name ORDER BY sku_weeks ASC, s.sku_id;
-- (c) stock-out incidence by season, using two CTEs
WITH total_by_season AS (
  SELECT c.season, COUNT(*) AS total
  FROM weekly_sales w JOIN calendar_weeks c ON w.week_no = c.week_no
  GROUP BY c.season
), affected_by_season AS (
  SELECT c.season, COUNT(*) AS affected
  FROM weekly_sales w JOIN calendar_weeks c ON w.week_no = c.week_no
  WHERE w.stockout_days > 0 GROUP BY c.season
)
SELECT t.season, t.total AS sku_weeks, COALESCE(a.affected,0) AS stockout_sku_weeks,
       ROUND(COALESCE(a.affected,0) * 100.0 / t.total, 2) AS incidence_pct
FROM total_by_season t LEFT JOIN affected_by_season a ON t.season = a.season
ORDER BY t.season;