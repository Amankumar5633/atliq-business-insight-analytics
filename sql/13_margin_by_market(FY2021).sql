SELECT market,
       ROUND(SUM(net_sales)/1e6, 1)                                 AS net_sales_m,
       ROUND(100*(1 - SUM(net_invoice_sales)/SUM(gross_sales)), 1)  AS pre_disc_pct,
       ROUND(100*(1 - SUM(net_sales)/SUM(net_invoice_sales)), 1)    AS post_disc_pct,
       ROUND(100*SUM(net_sales - total_cogs)/SUM(net_sales), 1)     AS gm_pct
FROM atliq_work.fact_clean
WHERE fiscal_year = '2021'
GROUP BY market
ORDER BY gm_pct;