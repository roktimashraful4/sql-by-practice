-- SBP-B01-C09-K001-S1
-- SQL by Practice, Book 01 · Chapter 09
-- case solution: Unfulfilled orders

SELECT o.order_id,
       o.status,
       c.name,
       c.email,
       COUNT(p.payment_id) AS successful_payments
FROM orders AS o
JOIN customers AS c
  ON c.customer_id = o.customer_id
LEFT JOIN payments AS p
  ON p.order_id = o.order_id
 AND p.status = 'succeeded'
WHERE o.status IN ('pending', 'paid')
GROUP BY o.order_id, o.status, c.name, c.email
ORDER BY o.order_id;
