-- SBP-B03-C06-Q019-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q019 · Medium · Code · Month-over-month growth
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
       ROUND(100 * (net_cash - LAG(net_cash) OVER (ORDER BY month))
             / NULLIF(LAG(net_cash) OVER (ORDER BY month), 0), 1) AS growth_pct
FROM monthly
ORDER BY month;
