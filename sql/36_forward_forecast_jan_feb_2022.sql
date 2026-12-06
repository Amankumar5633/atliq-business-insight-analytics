SELECT DATE_FORMAT(date,'%Y-%m') AS ym,
       SUM(forecast_qty) AS forecast_units,
       SUM(actual_qty)   AS actual_units
FROM atliq_work.fc_vs_act
WHERE date IN ('2021-01-01','2021-02-01','2022-01-01','2022-02-01')
GROUP BY ym ORDER BY ym;