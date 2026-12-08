-- SBP-B02-C12-E025-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E025 · Expert · Capstone: repair the Q4 operations report
-- solution

WITH q AS (
    SELECT TIMESTAMPTZ '2025-10-01 00:00:00+00' AS q_start,
           TIMESTAMPTZ '2026-01-01 00:00:00+00' AS q_end
),
teams AS (
    SELECT DISTINCT team FROM owners
),
new_leads AS (
    SELECT o.team, COUNT(*) AS n
    FROM leads AS l JOIN owners AS o ON o.owner_id = l.owner_id, q
    WHERE l.created_at >= q.q_start AND l.created_at < q.q_end
    GROUP BY o.team
),
acts AS (
    SELECT o.team, COUNT(*) AS n,
           AVG(a.duration_min) FILTER (WHERE a.kind = 'call') AS avg_call
    FROM activities AS a JOIN owners AS o ON o.owner_id = a.owner_id, q
    WHERE a.happened_at >= q.q_start AND a.happened_at < q.q_end
    GROUP BY o.team
),
closed AS (
    SELECT o.team, COUNT(*) AS n, SUM(d.amount) AS value
    FROM deals AS d
    JOIN leads AS l ON l.lead_id = d.lead_id
    JOIN owners AS o ON o.owner_id = l.owner_id
    WHERE d.closed_on >= DATE '2025-10-01' AND d.closed_on < DATE '2026-01-01'
    GROUP BY o.team
),
decided AS (
    SELECT o.team,
           COUNT(*) AS n,
           COUNT(*) FILTER (WHERE h.stage = 'won') AS won
    FROM lead_stage_history AS h
    JOIN leads AS l ON l.lead_id = h.lead_id
    JOIN owners AS o ON o.owner_id = l.owner_id, q
    WHERE h.stage IN ('won', 'lost')
      AND h.entered_at >= q.q_start AND h.entered_at < q.q_end
    GROUP BY o.team
)
SELECT t.team,
       COALESCE(n.n, 0) AS new_leads,
       COALESCE(a.n, 0) AS activities,
       COALESCE(c.n, 0) AS deals,
       COALESCE(c.value, 0) AS value,
       COALESCE(dc.n, 0) AS decided,
       ROUND(100.0 * dc.won / NULLIF(dc.n, 0), 1) AS win_rate_pct,
       ROUND(a.avg_call, 1) AS avg_call_min
FROM teams AS t
LEFT JOIN new_leads AS n  ON n.team  = t.team
LEFT JOIN acts      AS a  ON a.team  = t.team
LEFT JOIN closed    AS c  ON c.team  = t.team
LEFT JOIN decided   AS dc ON dc.team = t.team
ORDER BY t.team;
