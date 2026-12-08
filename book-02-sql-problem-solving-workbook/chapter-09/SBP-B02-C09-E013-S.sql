-- SBP-B02-C09-E013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E013 · Hard · Lead cohorts by month
-- solution

SELECT date_trunc('month', l.created_at)::date AS cohort,
       COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE l.status = 'won')  AS won,
       COUNT(*) FILTER (WHERE l.status = 'lost') AS lost,
       COUNT(*) FILTER (WHERE l.status IN ('new', 'working', 'qualified'))
           AS still_open,
       ROUND(100.0 * COUNT(*) FILTER (WHERE l.status = 'won')
             / NULLIF(COUNT(*) FILTER (WHERE l.status IN ('won', 'lost')), 0),
             1) AS win_rate_pct,
       ROUND(AVG(d.closed_on - l.created_at::date), 1) AS avg_days_to_win
FROM leads AS l
LEFT JOIN deals AS d ON d.lead_id = l.lead_id
GROUP BY date_trunc('month', l.created_at)
ORDER BY cohort;
