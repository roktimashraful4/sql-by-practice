-- SBP-B02-C08-E029-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E029 · Expert · Each rep's busiest and quietest month
-- solution

WITH monthly AS (
    SELECT owner_id, date_trunc('month', happened_at)::date AS month,
           COUNT(*) AS n
    FROM activities
    GROUP BY owner_id, date_trunc('month', happened_at)
),
ranked AS (
    SELECT owner_id, month, n,
           ROW_NUMBER()
               OVER (PARTITION BY owner_id ORDER BY n DESC, month) AS best_rn,
           ROW_NUMBER()
               OVER (PARTITION BY owner_id ORDER BY n ASC, month) AS worst_rn
    FROM monthly
)
SELECT owner_id,
       MAX(month) FILTER (WHERE best_rn = 1)  AS best_month,
       MAX(n)     FILTER (WHERE best_rn = 1)  AS best_count,
       MAX(month) FILTER (WHERE worst_rn = 1) AS worst_month,
       MAX(n)     FILTER (WHERE worst_rn = 1) AS worst_count
FROM ranked
GROUP BY owner_id
ORDER BY owner_id;
