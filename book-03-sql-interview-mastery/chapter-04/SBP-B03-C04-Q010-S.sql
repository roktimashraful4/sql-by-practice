-- SBP-B03-C04-Q010-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q010 · Medium · Code · Net revenue by month
-- model answer

SELECT date_trunc('month', charged_at)::date AS month,
       SUM(CASE status WHEN 'paid' THEN amount
                       WHEN 'refunded' THEN -amount
                       ELSE 0 END) AS net_cash
FROM charges
GROUP BY 1
ORDER BY 1;
