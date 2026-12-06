
-- 21b: top accounts, FY2021
SELECT customer_name, market,
       ROUND(SUM(CASE WHEN pre_invoice_discount_pct > 0.20
             THEN gross_sales * (pre_invoice_discount_pct - 0.20)
                  * (1 - COALESCE(post_invoice_pct, 0))
             ELSE 0 END)/1e6, 2) AS recovered_m
FROM atliq_work.fact_clean
WHERE fiscal_year = '2021'
GROUP BY customer_name, market
HAVING recovered_m > 0
ORDER BY recovered_m DESC
LIMIT 15;