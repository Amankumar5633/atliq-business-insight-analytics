SELECT fiscal_year,
       ROUND(100*SUM(atliq_sales)/SUM(total_market_sales),2)  AS atliq_pct,
       ROUND(100*SUM(dale_sales)/SUM(total_market_sales),2)   AS dale_pct,
       ROUND(100*SUM(innovo_sales)/SUM(total_market_sales),2) AS innovo_pct,
       ROUND(100*SUM(pacer_sales)/SUM(total_market_sales),2)  AS pacer_pct,
       ROUND(100*SUM(bp_sales)/SUM(total_market_sales),2)     AS bp_pct,
       ROUND(100*SUM(others_sales)/SUM(total_market_sales),2) AS others_pct,
       ROUND(SUM(total_market_sales),0) AS total_market_sales
FROM atliq_work.market_share
GROUP BY fiscal_year ORDER BY fiscal_year;