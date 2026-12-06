SELECT DATE_FORMAT(date,'%Y-%m-01') AS month_start, fiscal_year,
       SUM(sold_quantity)                   AS units,
       ROUND(SUM(gross_sales),2)            AS gross_sales,
       ROUND(SUM(net_invoice_sales),2)      AS net_invoice_sales,
       ROUND(SUM(net_sales),2)              AS net_sales,
       ROUND(SUM(total_cogs),2)             AS total_cogs,
       ROUND(100*SUM(net_sales-total_cogs)/SUM(net_sales),1) AS gm_pct
FROM atliq_work.fact_clean
GROUP BY month_start, fiscal_year
ORDER BY month_start;