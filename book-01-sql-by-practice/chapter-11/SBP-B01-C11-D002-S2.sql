-- SBP-B01-C11-D002-S2
-- SQL by Practice, Book 01 · Chapter 11
-- SQL Detective: The query that wanted one order

SELECT c.name,
       (SELECT MAX(o.order_id)
        FROM orders AS o
        WHERE o.customer_id = c.customer_id) AS latest_order_id
FROM customers AS c
ORDER BY c.customer_id;
