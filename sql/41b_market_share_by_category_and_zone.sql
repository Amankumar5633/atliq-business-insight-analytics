SELECT category, sub_zone,
       ROUND(SUM(total_market_sales),0) AS market_sales,
       ROUND(100*SUM(atliq_sales)/SUM(total_market_sales),2) AS atliq_share_pct
FROM atliq_work.market_share
WHERE fiscal_year = '2022'
GROUP BY category, sub_zone
ORDER BY atliq_share_pct DESC;