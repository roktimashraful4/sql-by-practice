-- SBP-B01-C16-X003
-- SQL by Practice, Book 01 · Chapter 16
-- worked example: stage 3a: collected cash by payment month

SELECT date_trunc('month', paid_at) AS month_start,
       SUM(amount)                  AS collected
FROM payments
WHERE status = 'succeeded'
  AND paid_at >= '2026-01-01 00:00:00+00'
  AND paid_at <  '2026-04-01 00:00:00+00'
GROUP BY date_trunc('month', paid_at)
ORDER BY month_start;
