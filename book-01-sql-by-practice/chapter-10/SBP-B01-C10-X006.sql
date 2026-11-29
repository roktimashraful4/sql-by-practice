-- SBP-B01-C10-X006
-- SQL by Practice, Book 01 · Chapter 10
-- worked example: successful payments per order

SELECT order_id,
       SUM(amount) AS paid
FROM payments
WHERE status = 'succeeded'
GROUP BY order_id
ORDER BY order_id;
