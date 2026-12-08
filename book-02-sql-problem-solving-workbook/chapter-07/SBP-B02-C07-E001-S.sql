-- SBP-B02-C07-E001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E001 · Easy · Signed value by month, in steps
-- solution

WITH monthly AS (
    SELECT date_trunc('month', closed_on)::date AS month,
           SUM(amount) AS signed_value
    FROM deals
    GROUP BY date_trunc('month', closed_on)
)
SELECT month, signed_value
FROM monthly
WHERE signed_value > 30000
ORDER BY month;
