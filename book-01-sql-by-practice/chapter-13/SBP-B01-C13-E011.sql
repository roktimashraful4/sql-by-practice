-- SBP-B01-C13-E011
-- SQL by Practice, Book 01 · Chapter 13
-- exercise solution: Running cash

SELECT payment_id, paid_at, amount,
       SUM(amount) OVER (ORDER BY paid_at, payment_id
                         ROWS BETWEEN UNBOUNDED PRECEDING
                         AND CURRENT ROW) AS running_total
FROM payments
WHERE status = 'succeeded'
ORDER BY paid_at, payment_id;
