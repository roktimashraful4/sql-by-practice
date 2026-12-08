-- SBP-B01-C08-X006
-- SQL by Practice, Book 01 · Chapter 08
-- worked example: all orders and canceled orders per customer

SELECT customer_id,
       COUNT(*) AS orders,
       SUM(CASE WHEN status = 'canceled' THEN 1 ELSE 0 END)
           AS canceled_orders
FROM orders
GROUP BY customer_id
ORDER BY customer_id;
