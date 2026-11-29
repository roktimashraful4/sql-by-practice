-- SBP-B01-C13-X004
-- SQL by Practice, Book 01 · Chapter 13
-- worked example: each customer's orders, numbered from 1

SELECT customer_id,
       order_id,
       ordered_at,
       ROW_NUMBER() OVER (PARTITION BY customer_id
                          ORDER BY ordered_at, order_id) AS nth_order
FROM orders
ORDER BY customer_id, nth_order;
