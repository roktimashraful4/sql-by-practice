-- SBP-B01-C09-X005
-- SQL by Practice, Book 01 · Chapter 09
-- worked example: every customer, with orders where they exist

SELECT c.customer_id, c.name, o.order_id, o.amount
FROM join_demo_customers AS c
LEFT JOIN join_demo_orders AS o
  ON o.customer_id = c.customer_id
ORDER BY c.customer_id, o.order_id;
