-- SBP-B03-C06-Q003-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q003 · Easy · Code · Running total of net cash
-- model answer

WITH monthly AS (
  SELECT date_trunc('month', charged_at)::date AS month,
         SUM(CASE status WHEN 'paid' THEN amount
                         WHEN 'refunded' THEN -amount
                         ELSE 0 END) AS net_cash
  FROM charges
  GROUP BY 1
)
SELECT month, net_cash,
       SUM(net_cash) OVER (ORDER BY month) AS running_net_cash
FROM monthly
ORDER BY month;
