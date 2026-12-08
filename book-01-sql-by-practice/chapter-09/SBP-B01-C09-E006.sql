-- SBP-B01-C09-E006
-- SQL by Practice, Book 01 · Chapter 09
-- exercise solution: Predict the inner join

SELECT c.name, o.order_id
FROM join_demo_customers AS c
JOIN join_demo_orders AS o
  ON o.customer_id = c.customer_id
ORDER BY o.order_id;
