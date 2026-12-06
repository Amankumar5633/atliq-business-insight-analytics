DROP TABLE IF EXISTS atliq_work.net_sales;
CREATE TABLE atliq_work.net_sales AS
SELECT
    s.date,
    CAST(YEAR(DATE_ADD(s.date, INTERVAL 4 MONTH)) AS CHAR) AS fiscal_year,
    s.division, s.category, s.product_code, s.product,
    s.market, s.platform, s.channel, s.customer_code, s.customer_name,
    s.sold_quantity,
    g.gross_price,
    s.sold_quantity * g.gross_price                          AS gross_sales,
    pre.pre_invoice_discount_pct,
    post.discounts_pct + post.other_deductions_pct           AS post_invoice_pct,
    m.manufacturing_cost,
    f.freight_pct, f.other_cost_pct
FROM gdb041.fact_sales_monthly s
LEFT JOIN gdb056.gross_price g
       ON g.product_code = s.product_code
      AND g.fiscal_year  = CAST(YEAR(DATE_ADD(s.date, INTERVAL 4 MONTH)) AS CHAR)
LEFT JOIN gdb056.pre_invoice_deductions pre
       ON pre.customer_code = s.customer_code
      AND pre.fiscal_year   = CAST(YEAR(DATE_ADD(s.date, INTERVAL 4 MONTH)) AS CHAR)
LEFT JOIN gdb056.post_invoice_deductions post
       ON post.customer_code = s.customer_code
      AND post.product_code  = s.product_code
      AND post.date          = s.date
LEFT JOIN gdb056.manufacturing_cost m
       ON m.product_code = s.product_code
      AND m.cost_year    = CAST(YEAR(DATE_ADD(s.date, INTERVAL 4 MONTH)) AS CHAR)
LEFT JOIN gdb056.freight_cost f
       ON f.market      = s.market
      AND f.fiscal_year = CAST(YEAR(DATE_ADD(s.date, INTERVAL 4 MONTH)) AS CHAR);