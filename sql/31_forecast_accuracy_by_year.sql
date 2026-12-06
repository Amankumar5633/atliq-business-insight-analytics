SELECT fiscal_year,
       COUNT(DISTINCT DATE_FORMAT(date,'%Y-%m')) AS months,
       SUM(forecast_qty) AS forecast_units,
       SUM(actual_qty)   AS actual_units,
       ROUND(100*(SUM(forecast_qty)-SUM(actual_qty))/SUM(actual_qty),1)  AS bias_pct,
       ROUND(100*SUM(ABS(forecast_qty-actual_qty))/SUM(actual_qty),1)    AS wape_pct,
       ROUND(100*GREATEST(0,1-SUM(ABS(forecast_qty-actual_qty))/SUM(actual_qty)),1) AS accuracy_pct,
       SUM(GREATEST(forecast_qty-actual_qty,0)) AS over_forecast_units,
       SUM(GREATEST(actual_qty-forecast_qty,0)) AS under_forecast_units
FROM atliq_work.fc_vs_act
WHERE date <= '2021-12-01'
GROUP BY fiscal_year ORDER BY fiscal_year;