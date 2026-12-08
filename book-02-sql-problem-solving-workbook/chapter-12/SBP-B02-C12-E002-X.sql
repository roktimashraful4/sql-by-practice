-- SBP-B02-C12-E002-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E002 · Hard · The 48-hour rule
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS breaches
FROM leads AS l
WHERE NOT EXISTS (SELECT 1
                  FROM activities AS a
                  WHERE a.lead_id = l.lead_id
                    AND a.happened_at <= l.created_at + INTERVAL '48 hours');
