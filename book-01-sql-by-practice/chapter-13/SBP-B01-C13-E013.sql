-- SBP-B01-C13-E013
-- SQL by Practice, Book 01 · Chapter 13
-- exercise solution: A running total by date, done right

SELECT payment_id,
       CAST(paid_at AS date) AS paid_on,
       amount,
       SUM(amount) OVER (ORDER BY CAST(paid_at AS date), payment_id
                         ROWS BETWEEN UNBOUNDED PRECEDING
                         AND CURRENT ROW) AS running_total
FROM payments
WHERE status = 'succeeded'
ORDER BY paid_on, payment_id;
