-- SBP-B02-C01-E020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E020 · Medium · Warm leads from two channels
-- solution

SELECT lead_id, source, score
FROM leads
WHERE (source = 'referral' OR source = 'event')
  AND score > 70
ORDER BY lead_id;
