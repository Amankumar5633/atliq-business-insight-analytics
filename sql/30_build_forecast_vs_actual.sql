CREATE INDEX idx_fcst_keys ON gdb041.fact_forecast_monthly (customer_code, product_code, date);

DROP TABLE IF EXISTS atliq_work.fc_vs_act;

-- Part 1: every forecast row, with actuals where they exist (0 if none)
CREATE TABLE atliq_work.fc_vs_act AS
SELECT f.date,
       CAST(YEAR(DATE_ADD(f.date, INTERVAL 4 MONTH)) AS CHAR) AS fiscal_year,
       f.division, f.category, f.product_code, f.product,
       f.market, f.platform, f.channel, f.customer_code, f.customer_name,
       f.forecast_quantity                AS forecast_qty,
       COALESCE(s.sold_quantity, 0)       AS actual_qty
FROM gdb041.fact_forecast_monthly f
LEFT JOIN gdb041.fact_sales_monthly s
       ON s.customer_code = f.customer_code
      AND s.product_code  = f.product_code
      AND s.date          = f.date;

-- Part 2: sales rows that had no forecast (forecast = 0)
INSERT INTO atliq_work.fc_vs_act
  (date, fiscal_year, division, category, product_code, product,
   market, platform, channel, customer_code, customer_name, forecast_qty, actual_qty)
SELECT s.date, CAST(YEAR(DATE_ADD(s.date, INTERVAL 4 MONTH)) AS CHAR),
       s.division, s.category, s.product_code, s.product,
       s.market, s.platform, s.channel, s.customer_code, s.customer_name,
       0, s.sold_quantity
FROM gdb041.fact_sales_monthly s
LEFT JOIN gdb041.fact_forecast_monthly f
       ON f.customer_code = s.customer_code
      AND f.product_code  = s.product_code
      AND f.date          = s.date
WHERE f.customer_code IS NULL;

CREATE INDEX idx_fva_fy   ON atliq_work.fc_vs_act (fiscal_year);
CREATE INDEX idx_fva_cust ON atliq_work.fc_vs_act (customer_code, fiscal_year);
CREATE INDEX idx_fva_date ON atliq_work.fc_vs_act (date);