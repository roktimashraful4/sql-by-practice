-- SBP-B02-C12-E025-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E025 · Expert · Capstone: repair the Q4 operations report
-- the query as given in the problem

SELECT o.team,
       COUNT(l.lead_id)                                   AS new_leads,
       COUNT(a.activity_id)                               AS activities,
       COUNT(d.deal_id)                                   AS deals,
       SUM(d.amount)                                      AS value,
       COUNT(*) FILTER (WHERE l.status = 'won')
         / NULLIF(COUNT(*) FILTER (WHERE l.status IN ('won', 'lost')), 0)
                                                          AS win_rate,
       ROUND(AVG(a.duration_min), 1)                      AS avg_call_min
FROM owners AS o
JOIN leads AS l ON l.owner_id = o.owner_id
LEFT JOIN activities AS a ON a.lead_id = l.lead_id
LEFT JOIN deals AS d ON d.lead_id = l.lead_id
WHERE l.created_at BETWEEN '2025-10-01' AND '2025-12-31'
  AND a.happened_at >= '2025-10-01'
GROUP BY o.team
ORDER BY o.team;
