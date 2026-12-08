-- SBP-B01-C07-E005
-- SQL by Practice, Book 01 · Chapter 07
-- exercise solution: Value of all lines

SELECT SUM(quantity * unit_price) AS line_value
FROM order_items;
