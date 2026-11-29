-- SBP-B01-C16-D001-S1
-- SQL by Practice, Book 01 · Chapter 16
-- SQL Detective: March cash, doubled in places

SELECT SUM(amount) AS collected
FROM payments
WHERE status = 'succeeded'
  AND paid_at >= '2026-03-01 00:00:00+00'
  AND paid_at <  '2026-04-01 00:00:00+00';
