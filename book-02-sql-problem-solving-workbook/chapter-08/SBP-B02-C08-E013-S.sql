-- SBP-B02-C08-E013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E013 · Hard · ROWS versus RANGE
-- solution

SELECT activity_id, happened_at, range_count, rows_count
FROM (SELECT activity_id, happened_at,
             COUNT(*) OVER (ORDER BY happened_at) AS range_count,
             COUNT(*) OVER (ORDER BY happened_at, activity_id
                            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
                 AS rows_count
      FROM activities) AS c
WHERE range_count <> rows_count
ORDER BY happened_at, activity_id;
