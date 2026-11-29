-- SBP-B01-C09-X004
-- SQL by Practice, Book 01 · Chapter 09
-- worked example: customer_id without a table
-- This statement is expected to FAIL; the book shows the error it raises.

SELECT customer_id, name, order_id
FROM join_demo_customers AS c
JOIN join_demo_orders AS o
  ON o.customer_id = c.customer_id;
