-- SBP-B01-C16-E004
-- SQL by Practice, Book 01 · Chapter 16
-- exercise solution: March cash out

SELECT COUNT(*) AS refunds, SUM(amount) AS refunded
FROM refunds
WHERE status = 'succeeded'
  AND refunded_at >= '2026-03-01 00:00:00+00'
  AND refunded_at <  '2026-04-01 00:00:00+00';
