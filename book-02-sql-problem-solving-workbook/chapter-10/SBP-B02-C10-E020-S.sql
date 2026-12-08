-- SBP-B02-C10-E020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E020 · Expert · Merging a duplicate customer
-- solution

WITH o AS (
    UPDATE orders SET customer_id = 1 WHERE customer_id = 6 RETURNING order_id
),
t AS (
    UPDATE support_tickets SET customer_id = 1 WHERE customer_id
        = 6 RETURNING ticket_id
),
x AS (
    UPDATE email_optouts SET customer_id = 1 WHERE customer_id
        = 6 RETURNING optout_id
)
DELETE FROM customers
WHERE customer_id = 6
  AND EXISTS (SELECT 1 FROM customers WHERE customer_id = 1)
RETURNING customer_id;

SELECT order_id, ordered_at, status
FROM orders
WHERE customer_id = 1
ORDER BY ordered_at;
