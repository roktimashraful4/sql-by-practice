-- SBP-B02-C06-E017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E017 · Hard · Each lead's latest activity
-- solution

SELECT a.lead_id, a.kind, a.happened_at
FROM activities AS a
WHERE a.happened_at = (SELECT MAX(x.happened_at)
                       FROM activities AS x
                       WHERE x.lead_id = a.lead_id)
ORDER BY a.lead_id, a.kind;
