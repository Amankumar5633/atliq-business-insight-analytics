WITH p AS (
  SELECT product_code, SUM(net_sales) AS r
  FROM atliq_work.fact_clean WHERE fiscal_year='2021' GROUP BY product_code),
c AS (SELECT r, SUM(r) OVER (ORDER BY r DESC) / SUM(r) OVER () AS cum FROM p)
SELECT CASE WHEN cum <= 0.70 THEN 'A' WHEN cum <= 0.90 THEN 'B' ELSE 'C' END AS abc_class,
       COUNT(*) AS products,
       ROUND(SUM(r)/1e6,1) AS net_sales_m,
       ROUND(100*SUM(r)/(SELECT SUM(r) FROM p),1) AS share_pct
FROM c GROUP BY abc_class ORDER BY abc_class;