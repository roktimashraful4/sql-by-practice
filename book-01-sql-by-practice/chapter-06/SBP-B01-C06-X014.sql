-- SBP-B01-C06-X014
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: exact tax, rounded only for display

SELECT item_id,
       quantity * unit_price                    AS line_value,
       quantity * unit_price * 0.0825           AS exact_tax,
       ROUND(quantity * unit_price * 0.0825, 2) AS tax
FROM order_items
WHERE order_id = 1001
ORDER BY item_id;
