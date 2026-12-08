-- SBP-B02-C08-E024-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E024 · Hard · First-touch attribution
-- solution

WITH first_touch AS (
    SELECT lead_id, kind
    FROM (SELECT lead_id, kind,
                 ROW_NUMBER() OVER (PARTITION BY lead_id
                                    ORDER BY happened_at, activity_id) AS rn
          FROM activities) AS a
    WHERE rn = 1
)
SELECT f.kind AS first_touch,
       COUNT(*) AS wins,
       SUM(d.amount) AS deal_value
FROM first_touch AS f
JOIN deals AS d ON d.lead_id = f.lead_id
GROUP BY f.kind
ORDER BY wins DESC, first_touch;
