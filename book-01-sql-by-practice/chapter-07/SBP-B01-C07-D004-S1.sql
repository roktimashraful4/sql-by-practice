-- SBP-B01-C07-D004-S1
-- SQL by Practice, Book 01 · Chapter 07
-- SQL Detective: The average of averages

SELECT COUNT(*)                             AS lines,
       ROUND(AVG(quantity * unit_price), 2) AS avg_line_value
FROM order_items;
