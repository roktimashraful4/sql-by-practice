-- SBP-B02-C09-E015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E015 · Hard · Quarter to date
-- solution

WITH months AS (
    SELECT d::date AS month
    FROM generate_series(DATE '2025-07-01', DATE '2025-12-01',
                         INTERVAL '1 month') AS d
),
monthly AS (
    SELECT m.month, COALESCE(SUM(d.amount), 0) AS signed
    FROM months AS m
    LEFT JOIN deals AS d ON date_trunc('month', d.closed_on)::date = m.month
    GROUP BY m.month
)
SELECT month, signed,
       SUM(signed)
           OVER (PARTITION BY date_trunc('quarter', month)
                 ORDER BY month) AS qtd,
       SUM(signed) OVER (ORDER BY month) AS half_year_to_date
FROM monthly
ORDER BY month;
