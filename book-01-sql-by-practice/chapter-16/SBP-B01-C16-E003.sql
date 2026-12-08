-- SBP-B01-C16-E003
-- SQL by Practice, Book 01 · Chapter 16
-- exercise solution: March cash in

SELECT COUNT(*) AS payments, SUM(amount) AS collected
FROM payments
WHERE status = 'succeeded'
  AND paid_at >= '2026-03-01 00:00:00+00'
  AND paid_at <  '2026-04-01 00:00:00+00';
