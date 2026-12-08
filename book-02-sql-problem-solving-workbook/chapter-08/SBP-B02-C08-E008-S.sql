-- SBP-B02-C08-E008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E008 · Medium · First and last touch
-- solution

SELECT DISTINCT lead_id,
       FIRST_VALUE(kind) OVER w AS first_kind,
       LAST_VALUE(kind)  OVER w AS last_kind
FROM activities
WINDOW w AS (PARTITION BY lead_id
             ORDER BY happened_at, activity_id
             ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
ORDER BY lead_id;
