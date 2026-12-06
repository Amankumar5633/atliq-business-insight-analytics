SELECT DATE_FORMAT(date,'%Y-%m-01') AS month_start,
       SUM(forecast_qty) AS forecast_units,
       SUM(actual_qty)   AS actual_units,
       ROUND(100*(SUM(forecast_qty)-SUM(actual_qty))/SUM(actual_qty),1) AS bias_pct,
       ROUND(100*SUM(ABS(forecast_qty-actual_qty))/SUM(actual_qty),1)   AS wape_pct
FROM atliq_work.fc_vs_act
WHERE date <= '2021-12-01'
GROUP BY month_start ORDER BY month_start;