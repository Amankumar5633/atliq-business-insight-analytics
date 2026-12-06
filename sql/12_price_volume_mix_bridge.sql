WITH p AS (
  SELECT product_code, fiscal_year, SUM(sold_quantity) AS q, SUM(net_sales) AS r
  FROM atliq_work.fact_clean
  WHERE fiscal_year IN ('2020','2021')
  GROUP BY product_code, fiscal_year),
a AS (
  SELECT p0.product_code, p0.q AS q0, p0.r AS r0, p1.q AS q1, p1.r AS r1
  FROM p p0 JOIN p p1 ON p1.product_code = p0.product_code
  WHERE p0.fiscal_year = '2020' AND p1.fiscal_year = '2021'),
t AS (SELECT SUM(q0) AS Q0, SUM(q1) AS Q1, SUM(r0) AS R0, SUM(r1) AS R1 FROM a)
SELECT
  ROUND((SELECT SUM(r) FROM p WHERE fiscal_year='2020')/1e6,2) AS start_m,
  ROUND((t.Q1 - t.Q0) * t.R0 / t.Q0 /1e6,2)                    AS volume_m,
  ROUND(((SELECT SUM((q1-q0)*r0/q0) FROM a) - (t.Q1-t.Q0)*t.R0/t.Q0)/1e6,2) AS mix_m,
  ROUND((SELECT SUM((r1/q1 - r0/q0)*q1) FROM a)/1e6,2)         AS price_m,
  ROUND((SELECT COALESCE(SUM(r),0) FROM p WHERE fiscal_year='2021'
         AND product_code NOT IN (SELECT product_code FROM a))/1e6,2) AS new_products_m,
  ROUND(-(SELECT COALESCE(SUM(r),0) FROM p WHERE fiscal_year='2020'
         AND product_code NOT IN (SELECT product_code FROM a))/1e6,2) AS lost_products_m,
  ROUND((SELECT SUM(r) FROM p WHERE fiscal_year='2021')/1e6,2) AS end_m
FROM t;