WITH s AS (
  SELECT fiscal_year, market,
         SUM(net_sales) AS ns, SUM(net_sales - total_cogs) AS gm
  FROM atliq_work.fact_clean GROUP BY fiscal_year, market)
SELECT s.fiscal_year,
       ROUND(SUM(s.ns)/1e6,1) AS net_sales_m,
       ROUND(SUM(s.gm)/1e6,1) AS gross_margin_m,
       ROUND(SUM(s.ns * o.ads_promotions_pct)/1e6,1)            AS ads_promotions_m,
       ROUND(SUM(s.ns * o.other_operational_expense_pct)/1e6,1) AS other_opex_m,
       ROUND(SUM(s.gm - s.ns*(o.ads_promotions_pct + o.other_operational_expense_pct))/1e6,1) AS net_profit_m,
       ROUND(100*SUM(s.gm - s.ns*(o.ads_promotions_pct + o.other_operational_expense_pct))
             / SUM(CASE WHEN o.market IS NOT NULL THEN s.ns END),1) AS net_profit_pct,
       ROUND(SUM(CASE WHEN o.market IS NULL THEN s.ns END)/1e6,2) AS net_sales_without_opex_m
FROM s LEFT JOIN atliq_work.opex o
       ON o.market = s.market AND o.fiscal_year = s.fiscal_year
GROUP BY s.fiscal_year ORDER BY s.fiscal_year;