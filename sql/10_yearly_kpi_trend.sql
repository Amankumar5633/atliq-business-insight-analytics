WITH y AS (
  SELECT fiscal_year,
         COUNT(DISTINCT DATE_FORMAT(date,'%Y-%m')) AS months,
         SUM(sold_quantity) AS units,
         SUM(net_sales) AS ns,
         SUM(net_sales - total_cogs) AS gm
  FROM atliq_work.fact_clean GROUP BY fiscal_year)
SELECT fiscal_year, months,
       ROUND(ns/1e6,1)    AS net_sales_m,
       ROUND(gm/1e6,1)    AS gross_margin_m,
       ROUND(100*gm/ns,1) AS gm_pct,
       ROUND(ns/units,2)  AS net_price_per_unit,
       ROUND(100*(ns/LAG(ns) OVER (ORDER BY fiscal_year)-1),1) AS ns_yoy_pct,
       ROUND(100*(gm/LAG(gm) OVER (ORDER BY fiscal_year)-1),1) AS gm_yoy_pct
FROM y ORDER BY fiscal_year;