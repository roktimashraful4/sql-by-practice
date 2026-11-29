-- SBP-B01-C07-X006
-- SQL by Practice, Book 01 · Chapter 07
-- worked example: aggregates over zero rows

SELECT COUNT(*)    AS line_count,
       SUM(amount) AS total_amount,
       MAX(amount) AS largest_amount
FROM payments
WHERE order_id = 9999;
