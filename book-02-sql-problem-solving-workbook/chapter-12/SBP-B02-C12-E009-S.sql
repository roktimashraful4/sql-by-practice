-- SBP-B02-C12-E009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E009 · Expert · Routing the unassigned leads
-- solution

WITH reps AS (
    SELECT o.owner_id, o.name,
           COUNT(l.lead_id) FILTER (
               WHERE l.status IN ('new', 'working', 'qualified')
           ) AS open_leads
    FROM owners AS o
    LEFT JOIN leads AS l ON l.owner_id = o.owner_id
    WHERE o.team = 'West'
    GROUP BY o.owner_id, o.name
),
ranked_reps AS (
    SELECT owner_id, name, open_leads,
           ROW_NUMBER() OVER (ORDER BY open_leads, owner_id) - 1 AS rep_no,
           COUNT(*) OVER () AS rep_count
    FROM reps
),
queue AS (
    SELECT lead_id, created_at,
           ROW_NUMBER() OVER (ORDER BY created_at, lead_id) - 1 AS lead_no
    FROM leads
    WHERE owner_id IS NULL
)
SELECT q.lead_id, q.created_at, r.name AS assign_to,
       r.open_leads + q.lead_no / r.rep_count AS open_before
FROM queue AS q
JOIN ranked_reps AS r ON r.rep_no = q.lead_no % r.rep_count
ORDER BY q.created_at;
