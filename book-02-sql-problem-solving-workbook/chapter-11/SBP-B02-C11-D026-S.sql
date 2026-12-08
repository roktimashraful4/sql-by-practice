-- SBP-B02-C11-D026-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D026 · Expert · Thirty-four last touches
-- solution

WITH ranked AS (
    SELECT lead_id, kind,
           ROW_NUMBER() OVER (PARTITION BY lead_id
                              ORDER BY happened_at DESC, activity_id DESC)
               AS rn
    FROM activities
)
SELECT kind, COUNT(*) AS leads
FROM ranked
WHERE rn = 1
GROUP BY kind
ORDER BY kind;
