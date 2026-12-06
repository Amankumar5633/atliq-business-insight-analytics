WITH c AS (
  SELECT customer_code, MAX(customer_name) AS customer, MAX(market) AS market, SUM(net_sales) AS r
  FROM atliq_work.fact_clean WHERE fiscal_year='2021' GROUP BY customer_code)
SELECT RANK() OVER (ORDER BY r DESC) AS rnk, customer, market,
       ROUND(r/1e6,2) AS net_sales_m,
       ROUND(100*r/SUM(r) OVER (),2) AS share_pct,
       ROUND(100*SUM(r) OVER (ORDER BY r DESC)/SUM(r) OVER (),1) AS cum_share_pct
FROM c ORDER BY r DESC LIMIT 25;