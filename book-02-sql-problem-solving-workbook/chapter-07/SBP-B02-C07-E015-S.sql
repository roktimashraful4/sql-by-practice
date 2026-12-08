-- SBP-B02-C07-E015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E015 · Hard · A referral loop
-- solution

WITH RECURSIVE referrals (referrer, referred) AS (
    VALUES (2001, 2002), (2002, 2015), (2015, 2021), (2021, 2002), (2002, 2028)
),
walk AS (
    SELECT 2001 AS lead_id, 0 AS depth, ARRAY[2001] AS visited
    UNION ALL
    SELECT r.referred, w.depth + 1, w.visited || r.referred
    FROM walk AS w
    JOIN referrals AS r ON r.referrer = w.lead_id
    WHERE NOT r.referred = ANY (w.visited)
)
SELECT lead_id, depth, array_to_string(visited, ' > ') AS path
FROM walk
ORDER BY depth, lead_id;
