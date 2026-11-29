-- SBP-B01-C09-X006
-- SQL by Practice, Book 01 · Chapter 09
-- worked example: customers with no orders

SELECT c.customer_id, c.name
FROM join_demo_customers AS c
LEFT JOIN join_demo_orders AS o
  ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;
