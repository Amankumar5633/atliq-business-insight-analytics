WITH c AS (SELECT customer_code, CAST(fiscal_year AS UNSIGNED) AS fy
           FROM atliq_work.fact_clean GROUP BY customer_code, fiscal_year)
SELECT 'new' AS type, c1.fy, COUNT(*) AS customers
FROM c c1 LEFT JOIN c c0 ON c0.customer_code = c1.customer_code AND c0.fy = c1.fy - 1
WHERE c0.customer_code IS NULL AND c1.fy > 2018 GROUP BY c1.fy
UNION ALL
SELECT 'lost', c0.fy + 1, COUNT(*)
FROM c c0 LEFT JOIN c c1 ON c1.customer_code = c0.customer_code AND c1.fy = c0.fy + 1
WHERE c1.customer_code IS NULL AND c0.fy < 2022 GROUP BY c0.fy + 1
ORDER BY fy, type;