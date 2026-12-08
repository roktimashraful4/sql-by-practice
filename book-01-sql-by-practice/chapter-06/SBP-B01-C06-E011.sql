-- SBP-B01-C06-E011
-- SQL by Practice, Book 01 · Chapter 06
-- exercise solution: Tax for the receipt

SELECT item_id,
       quantity * unit_price                    AS line_value,
       ROUND(quantity * unit_price * 0.0825, 2) AS tax
FROM order_items
WHERE order_id = 1005
ORDER BY item_id;
