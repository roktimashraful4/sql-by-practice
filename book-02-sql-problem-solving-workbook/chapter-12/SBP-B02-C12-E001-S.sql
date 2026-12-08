-- SBP-B02-C12-E001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E001 · Hard · The Q4 rep scorecard
-- solution

WITH open_leads AS (
    SELECT owner_id, COUNT(*) AS n
    FROM leads
    WHERE status IN ('new', 'working', 'qualified')
    GROUP BY owner_id
),
q4_acts AS (
    SELECT owner_id, COUNT(*) AS n
    FROM activities
    WHERE happened_at >= TIMESTAMPTZ '2025-10-01 00:00:00+00'
      AND happened_at <  TIMESTAMPTZ '2026-01-01 00:00:00+00'
    GROUP BY owner_id
),
q4_deals AS (
    SELECT l.owner_id, COUNT(*) AS n, SUM(d.amount) AS value
    FROM deals AS d
    JOIN leads AS l ON l.lead_id = d.lead_id
    WHERE d.closed_on >= DATE '2025-10-01' AND d.closed_on < DATE '2026-01-01'
    GROUP BY l.owner_id
)
SELECT o.owner_id, o.name,
       COALESCE(ol.n, 0) AS open_leads,
       COALESCE(qa.n, 0) AS q4_activities,
       COALESCE(qd.n, 0) AS q4_deals,
       COALESCE(qd.value, 0) AS q4_value
FROM owners AS o
LEFT JOIN open_leads AS ol ON ol.owner_id = o.owner_id
LEFT JOIN q4_acts    AS qa ON qa.owner_id = o.owner_id
LEFT JOIN q4_deals   AS qd ON qd.owner_id = o.owner_id
ORDER BY o.owner_id;
