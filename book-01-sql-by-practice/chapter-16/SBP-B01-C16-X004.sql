-- SBP-B01-C16-X004
-- SQL by Practice, Book 01 · Chapter 16
-- worked example: stage 3b: refunds by refund month

SELECT date_trunc('month', refunded_at) AS month_start,
       SUM(amount)                      AS refunded
FROM refunds
WHERE status = 'succeeded'
  AND refunded_at >= '2026-01-01 00:00:00+00'
  AND refunded_at <  '2026-04-01 00:00:00+00'
GROUP BY date_trunc('month', refunded_at)
ORDER BY month_start;
