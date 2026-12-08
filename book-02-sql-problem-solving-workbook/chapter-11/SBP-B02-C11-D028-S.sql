-- SBP-B02-C11-D028-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D028 · Expert · The December cohort goes quiet
-- solution

SELECT date_trunc('month', l.created_at)::date AS cohort,
       (EXTRACT(YEAR FROM a.happened_at) * 12
        + EXTRACT(MONTH FROM a.happened_at))
     - (EXTRACT(YEAR FROM l.created_at) * 12
        + EXTRACT(MONTH FROM l.created_at)) AS month_offset,
       COUNT(DISTINCT a.lead_id) AS active_leads
FROM leads AS l
JOIN activities AS a ON a.lead_id = l.lead_id
WHERE l.created_at >= DATE '2025-11-01'
GROUP BY 1, 2
ORDER BY 1, 2;
