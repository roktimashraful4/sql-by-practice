-- SBP-B02-C11-D026-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D026 · Expert · Thirty-four last touches
-- the query as given in the problem

WITH last_touch AS (
    SELECT lead_id, MAX(happened_at) AS last_at
    FROM activities
    GROUP BY lead_id
)
SELECT a.kind, COUNT(*) AS leads
FROM last_touch AS t
JOIN activities AS a ON a.lead_id = t.lead_id AND a.happened_at = t.last_at
GROUP BY a.kind
ORDER BY a.kind;
