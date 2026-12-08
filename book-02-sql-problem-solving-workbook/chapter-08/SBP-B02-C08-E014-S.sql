-- SBP-B02-C08-E014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E014 · Hard · A moving average of call length
-- solution

SELECT owner_id, activity_id, duration_min,
       ROUND(AVG(duration_min) OVER (PARTITION BY owner_id
                                     ORDER BY happened_at, activity_id
                                     ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),
                                     1) AS moving_avg
FROM activities
WHERE kind = 'call'
ORDER BY owner_id, happened_at, activity_id;
