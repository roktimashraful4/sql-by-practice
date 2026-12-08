-- SBP-B01-C07-E009
-- SQL by Practice, Book 01 · Chapter 07
-- exercise solution: Payment attempts by status

SELECT status,
       COUNT(*)    AS attempts,
       SUM(amount) AS amount
FROM payments
GROUP BY status
ORDER BY status;
