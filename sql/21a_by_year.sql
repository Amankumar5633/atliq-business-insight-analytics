-- 21a: by fiscal year
SELECT fiscal_year,
       ROUND(SUM(CASE WHEN pre_invoice_discount_pct > 0.20
             THEN gross_sales * (pre_invoice_discount_pct - 0.20)
                  * (1 - COALESCE(post_invoice_pct, 0))
             ELSE 0 END)/1e6, 2)                  AS recovered_m,
       ROUND(SUM(net_sales - total_cogs)/1e6, 2)  AS current_margin_m
FROM atliq_work.fact_clean
GROUP BY fiscal_year ORDER BY fiscal_year;