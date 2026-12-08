-- SBP-B02-C11-D011-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D011 · Hard · More money than was signed
-- verification query (not printed; produces a number quoted in the text)

-- Setup: earlier steps this one depends on. Run in a scratch database,
-- or reload the data afterward with setup.sql.
-- from SBP-B02-C11-D011-S
WITH signed AS (
    SELECT l.account_id, SUM(d.amount) AS signed
    FROM deals AS d JOIN leads AS l ON l.lead_id = d.lead_id
    GROUP BY l.account_id
),
touches AS (
    SELECT l.account_id, COUNT(*) AS activities
    FROM activities AS a JOIN leads AS l ON l.lead_id = a.lead_id
    GROUP BY l.account_id
)
SELECT a.account_id, s.signed, COALESCE(t.activities, 0) AS activities
FROM accounts AS a
LEFT JOIN signed  AS s ON s.account_id = a.account_id
LEFT JOIN touches AS t ON t.account_id = a.account_id
WHERE EXISTS (SELECT 1 FROM leads AS l WHERE l.account_id = a.account_id)
ORDER BY a.account_id;

-- This step
SELECT SUM(d.amount) AS signed_total
FROM deals AS d
JOIN leads AS l USING (lead_id)
WHERE l.account_id IS NOT NULL;
