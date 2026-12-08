-- SBP-B01-C08-E009
-- SQL by Practice, Book 01 · Chapter 08
-- exercise solution: Big-ticket value per order

SELECT order_id,
       SUM(quantity * unit_price) AS order_value,
       SUM(CASE WHEN unit_price >= 100
                THEN quantity * unit_price ELSE 0 END) AS big_ticket_value
FROM order_items
GROUP BY order_id
ORDER BY order_id;
