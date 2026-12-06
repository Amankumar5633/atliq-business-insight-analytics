SELECT customer_name, market,
       SUM(actual_qty)   AS actual_units,
       SUM(forecast_qty) AS forecast_units,
       ROUND(100*(SUM(forecast_qty)-SUM(actual_qty))/SUM(actual_qty),1) AS bias_pct,
       ROUND(100*SUM(ABS(forecast_qty-actual_qty))/SUM(actual_qty),1)   AS wape_pct,
       ROUND(100*GREATEST(0,1-SUM(ABS(forecast_qty-actual_qty))/SUM(actual_qty)),1) AS accuracy_pct
FROM atliq_work.fc_vs_act
WHERE fiscal_year = '2021' AND date <= '2021-12-01'
GROUP BY customer_code, customer_name, market
HAVING SUM(actual_qty) > 100000
ORDER BY wape_pct DESC
LIMIT 20;