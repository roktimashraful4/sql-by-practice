-- SBP-B02-C08-E019-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E019 · Hard · Best lead per account
-- solution

SELECT account_id, lead_id, full_name, score
FROM (SELECT account_id, lead_id, full_name, score,
             ROW_NUMBER() OVER (PARTITION BY account_id
                                ORDER BY score DESC NULLS LAST,
                                         created_at DESC, lead_id DESC) AS rn
      FROM leads
      WHERE account_id IS NOT NULL) AS ranked
WHERE rn = 1
ORDER BY account_id;
