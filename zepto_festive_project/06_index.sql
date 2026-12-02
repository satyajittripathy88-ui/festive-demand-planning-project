-- Before index plan: [(2, 0, 0, 'SCAN weekly_sales')]
EXPLAIN QUERY PLAN SELECT * FROM weekly_sales WHERE sku_id = 13;
-- Create the index
CREATE INDEX idx_ws_sku ON weekly_sales(sku_id);
-- After index plan: [(3, 0, 0, 'SEARCH weekly_sales USING INDEX idx_ws_sku (sku_id=?)')]
EXPLAIN QUERY PLAN SELECT * FROM weekly_sales WHERE sku_id = 13;
-- sku_id is suitable because it is repeatedly used to filter and join weekly_sales.