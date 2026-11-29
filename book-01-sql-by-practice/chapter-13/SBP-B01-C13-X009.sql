-- SBP-B01-C13-X009
-- SQL by Practice, Book 01 · Chapter 13
-- worked example: running total by date with the default frame

SELECT payment_id,
       CAST(paid_at AS date) AS paid_on,
       amount,
       SUM(amount) OVER (ORDER BY CAST(paid_at AS date)) AS running_total
FROM payments
WHERE status = 'succeeded'
ORDER BY paid_on, payment_id;
