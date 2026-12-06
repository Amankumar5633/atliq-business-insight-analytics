WITH act AS (
  SELECT market, DATE(date) AS m,
         SUM(net_sales) AS ns, SUM(net_sales - total_cogs) AS gm
  FROM atliq_work.fact_clean
  WHERE date BETWEEN '2021-09-01' AND '2021-12-01'
  GROUP BY market, DATE(date)),
j AS (
  SELECT a.m, a.ns, a.gm,
         a.gm - a.ns * (o.ads_promotions_pct + o.other_operational_expense_pct) AS np,
         t.ns_target, t.gm_target, t.np_target
  FROM act a
  JOIN atliq_work.targets t ON t.market = a.market AND t.month = a.m
  JOIN atliq_work.opex o    ON o.market = a.market AND o.fiscal_year = '2022')
SELECT DATE_FORMAT(m,'%Y-%m') AS month,
       ROUND(SUM(ns)/1e6,1) AS ns_actual_m, ROUND(SUM(ns_target)/1e6,1) AS ns_target_m,
       ROUND(SUM(gm)/1e6,1) AS gm_actual_m, ROUND(SUM(gm_target)/1e6,1) AS gm_target_m,
       ROUND(SUM(np)/1e6,1) AS np_actual_m, ROUND(SUM(np_target)/1e6,1) AS np_target_m
FROM j GROUP BY m ORDER BY m;