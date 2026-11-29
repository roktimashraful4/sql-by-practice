-- SBP-B01-C07-D004-E1
-- SQL by Practice, Book 01 · Chapter 07
-- SQL Detective evidence: The average of averages

SELECT order_id,
       COUNT(*)                            AS lines,
       ROUND(AVG(quantity * unit_price), 2) AS avg_line_value
FROM order_items
GROUP BY order_id
ORDER BY order_id;
