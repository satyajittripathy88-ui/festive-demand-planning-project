WITH training AS (
 SELECT sku_id, AVG(units_sold) AS baseline
 FROM weekly_sales WHERE week_no BETWEEN 73 AND 84 AND stockout_days=0 GROUP BY sku_id
), holdback AS (
 SELECT sku_id, AVG(units_sold) AS actual
 FROM weekly_sales WHERE week_no BETWEEN 85 AND 88 GROUP BY sku_id
), gaps AS (
 SELECT s.category, s.sku_id, (h.actual-t.baseline)*100.0/t.baseline AS gap_pct
 FROM skus s JOIN training t ON s.sku_id=t.sku_id JOIN holdback h ON s.sku_id=h.sku_id
)
SELECT category, COUNT(*) AS sku_count, ROUND(AVG(gap_pct),2) AS avg_gap_pct
FROM gaps GROUP BY category ORDER BY category;