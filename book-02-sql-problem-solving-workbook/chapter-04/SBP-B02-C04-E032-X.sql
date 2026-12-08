-- SBP-B02-C04-E032-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E032 · Expert · One row per account, four measures
-- the query as given in the problem

SELECT COUNT(*) AS leads,
       SUM(est_value) FILTER (WHERE status IN ('new', 'working', 'qualified'))
         AS open_est_value,
       (SELECT SUM(d.amount)
        FROM deals AS d
        JOIN leads AS l USING (lead_id)
        WHERE l.account_id IS NOT NULL) AS deal_value,
       (SELECT COUNT(*)
        FROM activities AS a
        JOIN leads AS l USING (lead_id)
        WHERE l.account_id IS NOT NULL) AS activities
FROM leads
WHERE account_id IS NOT NULL;
