-- SBP-B01-C13-E010
-- SQL by Practice, Book 01 · Chapter 13
-- exercise solution: Latest order per customer

WITH numbered AS (
    SELECT customer_id, order_id, ordered_at,
           ROW_NUMBER() OVER (PARTITION BY customer_id
                              ORDER BY ordered_at DESC,
                                       order_id DESC) AS recency
    FROM orders
)
SELECT customer_id, order_id, ordered_at
FROM numbered
WHERE recency = 1
ORDER BY customer_id;
