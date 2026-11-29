-- SBP-B01-C13-X005
-- SQL by Practice, Book 01 · Chapter 13
-- worked example: each customer's first order

WITH numbered AS (
    SELECT customer_id,
           order_id,
           ordered_at,
           ROW_NUMBER() OVER (PARTITION BY customer_id
                              ORDER BY ordered_at, order_id) AS nth_order
    FROM orders
)
SELECT customer_id, order_id, ordered_at
FROM numbered
WHERE nth_order = 1
ORDER BY customer_id;
