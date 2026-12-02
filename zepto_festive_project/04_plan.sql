-- (a) Plan table: all averages use clean weeks only
WITH pre_festive AS (
  SELECT sku_id, AVG(units_sold) AS pre_avg
  FROM weekly_sales WHERE week_no BETWEEN 25 AND 36 AND stockout_days = 0 GROUP BY sku_id
), last_festive AS (
  SELECT sku_id, AVG(units_sold) AS festive_avg
  FROM weekly_sales WHERE week_no BETWEEN 37 AND 40 AND stockout_days = 0 GROUP BY sku_id
), sku_uplift AS (
  SELECT p.sku_id, f.festive_avg / p.pre_avg AS sku_uplift
  FROM pre_festive p JOIN last_festive f ON p.sku_id = f.sku_id
), category_uplift AS (
  SELECT s.category, AVG(u.sku_uplift) AS category_uplift
  FROM sku_uplift u JOIN skus s ON u.sku_id = s.sku_id GROUP BY s.category
), current_baseline AS (
  SELECT sku_id, COUNT(*) AS clean_weeks, AVG(units_sold) AS baseline_units
  FROM weekly_sales WHERE week_no BETWEEN 77 AND 88 AND stockout_days = 0 GROUP BY sku_id
)
SELECT s.sku_id, s.sku_name, s.category, b.clean_weeks,
       ROUND(b.baseline_units, 2) AS baseline_units,
       ROUND(c.category_uplift, 4) AS category_uplift,
       ROUND(b.baseline_units * c.category_uplift, 0) AS planned_weekly_units,
       o.committed_weekly_units
FROM current_baseline b JOIN skus s ON b.sku_id = s.sku_id
JOIN category_uplift c ON s.category = c.category
JOIN committed_orders o ON s.sku_id = o.sku_id
ORDER BY s.sku_id;

-- (b) Export this query to focus_weeks.csv (8 focus SKUs x clean rows in weeks 77-88)
WITH festive_totals AS (
  SELECT s.sku_id, s.sku_name, s.category, SUM(w.units_sold) AS festive_units
  FROM weekly_sales w JOIN skus s ON w.sku_id=s.sku_id
  WHERE w.week_no BETWEEN 37 AND 40 GROUP BY s.sku_id, s.sku_name, s.category
), ranked AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY category ORDER BY festive_units DESC, sku_id) AS rn
  FROM festive_totals
), focus AS (SELECT sku_id FROM ranked WHERE rn <= 2)
SELECT w.week_no, w.sku_id, s.sku_name, s.category, w.units_sold
FROM weekly_sales w JOIN skus s ON w.sku_id=s.sku_id JOIN focus f ON f.sku_id=w.sku_id
WHERE w.week_no BETWEEN 77 AND 88 AND w.stockout_days=0
ORDER BY w.sku_id, w.week_no;

-- (c) Diagnostic only: category uplift including stock-out weeks
WITH bp AS (
 SELECT sku_id, AVG(units_sold) AS a FROM weekly_sales WHERE week_no BETWEEN 25 AND 36 GROUP BY sku_id
), fp AS (
 SELECT sku_id, AVG(units_sold) AS a FROM weekly_sales WHERE week_no BETWEEN 37 AND 40 GROUP BY sku_id
)
SELECT s.category, ROUND(AVG(fp.a / bp.a),4) AS category_uplift_all_weeks
FROM skus s JOIN bp ON s.sku_id=bp.sku_id JOIN fp ON s.sku_id=fp.sku_id
GROUP BY s.category ORDER BY s.category;
-- All-weeks uplifts are lower because stock-out weeks record constrained sales, not full demand.