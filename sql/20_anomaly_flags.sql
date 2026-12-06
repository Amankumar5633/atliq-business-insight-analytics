WITH m AS (
  SELECT DATE_FORMAT(date,'%Y-%m') AS ym, SUM(net_sales) AS r
  FROM atliq_work.fact_clean GROUP BY ym),
x AS (SELECT ym, r, 100*(r/LAG(r) OVER (ORDER BY ym)-1) AS mom FROM m)
SELECT ym, ROUND(r/1e6,1) AS net_sales_m, ROUND(mom,0) AS mom_pct
FROM x WHERE ABS(mom) > 40 ORDER BY ym;