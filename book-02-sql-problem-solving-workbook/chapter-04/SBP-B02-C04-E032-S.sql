-- SBP-B02-C04-E032-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E032 · Expert · One row per account, four measures
-- solution

SELECT a.account_id, a.name,
       COALESCE(ls.leads, 0)          AS leads,
       COALESCE(ls.open_est_value, 0) AS open_est_value,
       COALESCE(ds.deal_value, 0)     AS deal_value,
       COALESCE(acts.activities, 0)   AS activities
FROM accounts AS a
LEFT JOIN (SELECT account_id,
                  COUNT(*) AS leads,
                  SUM(est_value) FILTER (WHERE status IN ('new', 'working',
                                                          'qualified'))
                    AS open_est_value
           FROM leads
           GROUP BY account_id) AS ls ON ls.account_id = a.account_id
LEFT JOIN (SELECT l.account_id, SUM(d.amount) AS deal_value
           FROM deals AS d JOIN leads AS l ON l.lead_id = d.lead_id
           GROUP BY l.account_id) AS ds ON ds.account_id = a.account_id
LEFT JOIN (SELECT l.account_id, COUNT(*) AS activities
           FROM activities AS x JOIN leads AS l ON l.lead_id = x.lead_id
           GROUP BY l.account_id) AS acts ON acts.account_id = a.account_id
ORDER BY a.account_id;
