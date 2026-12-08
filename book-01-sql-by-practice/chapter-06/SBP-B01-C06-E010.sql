-- SBP-B01-C06-E010
-- SQL by Practice, Book 01 · Chapter 06
-- exercise solution: Exact tax

SELECT item_id,
       quantity * unit_price          AS line_value,
       quantity * unit_price * 0.0825 AS exact_tax
FROM order_items
WHERE order_id = 1005
ORDER BY item_id;
