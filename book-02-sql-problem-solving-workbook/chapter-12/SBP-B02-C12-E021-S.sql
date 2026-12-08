-- SBP-B02-C12-E021-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E021 · Expert · Page two of the leaderboard
-- solution

WITH cursor AS (
    SELECT score AS s, lead_id AS id FROM leads WHERE lead_id = 2005
)
SELECT l.lead_id, l.score
FROM leads AS l, cursor AS c
WHERE (c.s IS NOT NULL AND (l.score < c.s
                            OR (l.score = c.s AND l.lead_id > c.id)
                            OR l.score IS NULL))
   OR (c.s IS NULL AND l.score IS NULL AND l.lead_id > c.id)
ORDER BY l.score DESC NULLS LAST, l.lead_id
LIMIT 10;
