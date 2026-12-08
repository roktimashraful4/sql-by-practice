-- SBP-B01-C10-E005
-- SQL by Practice, Book 01 · Chapter 10
-- exercise solution: Orders with several lines

SELECT order_id, COUNT(*) AS lines
FROM order_items
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY order_id;
