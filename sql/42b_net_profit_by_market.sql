SELECT s.market,
       ROUND(s.ns/1e6,1) AS net_sales_m,
       ROUND(100*s.gm/s.ns,1) AS gm_pct,
       ROUND(100*(o.ads_promotions_pct + o.other_operational_expense_pct),1) AS opex_pct,
       ROUND((s.gm - s.ns*(o.ads_promotions_pct + o.other_operational_expense_pct))/1e6,1) AS net_profit_m,
       ROUND(100*(s.gm - s.ns*(o.ads_promotions_pct + o.other_operational_expense_pct))/s.ns,1) AS net_profit_pct
FROM (SELECT market, SUM(net_sales) AS ns, SUM(net_sales - total_cogs) AS gm
      FROM atliq_work.fact_clean WHERE fiscal_year = '2021' GROUP BY market) s
JOIN atliq_work.opex o ON o.market = s.market AND o.fiscal_year = '2021'
ORDER BY net_profit_pct;