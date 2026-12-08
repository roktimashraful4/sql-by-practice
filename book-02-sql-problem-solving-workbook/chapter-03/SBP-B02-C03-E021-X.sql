-- SBP-B02-C03-E021-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E021 · Medium · Win rate per account, safely
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS no_rate
FROM (SELECT account_id
      FROM leads
      WHERE account_id IS NOT NULL
      GROUP BY account_id
      HAVING COUNT(*) FILTER (WHERE status IN ('won', 'lost')) = 0) AS t;
