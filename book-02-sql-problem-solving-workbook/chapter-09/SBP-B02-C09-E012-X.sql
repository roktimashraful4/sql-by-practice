-- SBP-B02-C09-E012-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E012 · Hard · A rolling 30 days
-- verification query (not printed; produces a number quoted in the text)

SELECT MAX(n) AS peak
FROM (SELECT COUNT(*) OVER (ORDER BY created_at
                            RANGE BETWEEN INTERVAL '30 days' PRECEDING
                                      AND CURRENT ROW) AS n
      FROM leads) AS t;
