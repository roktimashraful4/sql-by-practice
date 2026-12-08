-- SBP-B02-C12-E002-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E002 · Hard · The 48-hour rule
-- solution

WITH firsts AS (
    SELECT l.lead_id, l.owner_id, l.created_at, MIN(a.happened_at) AS first_at
    FROM leads AS l
    LEFT JOIN activities AS a ON a.lead_id = l.lead_id
    WHERE l.created_at < TIMESTAMPTZ '2026-01-31 00:00:00+00'
        - INTERVAL '48 hours'
    GROUP BY l.lead_id, l.owner_id, l.created_at
)
SELECT COALESCE(o.name, '(unassigned)') AS owner,
       COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE f.first_at IS NULL
                           OR f.first_at > f.created_at + INTERVAL '48 hours')
           AS breaches,
       ROUND(100.0 * COUNT(*) FILTER (WHERE f.first_at IS NULL
                                         OR f.first_at > f.created_at
                                             + INTERVAL '48 hours')
             / COUNT(*)) AS breach_pct
FROM firsts AS f
LEFT JOIN owners AS o ON o.owner_id = f.owner_id
GROUP BY o.name
ORDER BY breach_pct DESC, owner;
