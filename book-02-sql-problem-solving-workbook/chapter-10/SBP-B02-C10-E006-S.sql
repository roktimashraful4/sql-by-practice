-- SBP-B02-C10-E006-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E006 · Medium · Estimates that turned into deals
-- solution

WITH changed AS (
    UPDATE leads AS l
    SET est_value = d.amount
    FROM deals AS d
    WHERE d.lead_id = l.lead_id
      AND l.est_value IS DISTINCT FROM d.amount
    RETURNING l.lead_id, l.est_value, d.amount
)
SELECT lead_id, est_value, amount
FROM changed
ORDER BY lead_id;
