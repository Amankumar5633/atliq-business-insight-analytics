WITH m AS (
  SELECT fiscal_year, MONTH(date) AS mo, SUM(net_sales) AS r
  FROM atliq_work.fact_clean
  WHERE fiscal_year IN ('2019','2021') GROUP BY fiscal_year, MONTH(date)),
a AS (SELECT fiscal_year, AVG(r) AS avg_r FROM m GROUP BY fiscal_year)
SELECT m.mo AS calendar_month, ROUND(AVG(m.r/a.avg_r),2) AS seasonality_index
FROM m JOIN a USING (fiscal_year)
GROUP BY m.mo
ORDER BY MOD(m.mo + 3, 12);