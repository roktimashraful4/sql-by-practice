-- SBP-B01-C16-D002-E1
-- SQL by Practice, Book 01 · Chapter 16
-- SQL Detective evidence: February's missing evening

SELECT SUM(amount) AS collected
FROM payments
WHERE status = 'succeeded'
  AND paid_at BETWEEN '2026-02-01' AND '2026-02-28';
