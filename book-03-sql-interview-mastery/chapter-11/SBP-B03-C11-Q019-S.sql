-- SBP-B03-C11-Q019-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q019 · Expert · Debug · The daily revenue chart
-- model answer

WITH days AS (
  SELECT d::date AS day
  FROM generate_series(DATE '2026-03-01', DATE '2026-03-10', INTERVAL '1 day') AS d
),
net AS (
  SELECT charged_at::date AS day,
         SUM(CASE status WHEN 'paid' THEN amount
                         WHEN 'refunded' THEN -amount
                         ELSE 0.00 END) AS net_cash
  FROM charges
  GROUP BY 1
)
SELECT days.day, COALESCE(net.net_cash, 0.00) AS net_cash,
       SUM(COALESCE(net.net_cash, 0.00)) OVER () AS period_total
FROM days
LEFT JOIN net ON net.day = days.day
ORDER BY days.day;
