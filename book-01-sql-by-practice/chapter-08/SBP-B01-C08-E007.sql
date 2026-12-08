-- SBP-B01-C08-E007
-- SQL by Practice, Book 01 · Chapter 08
-- exercise solution: Paid orders per customer

SELECT customer_id,
       COUNT(*) AS orders,
       SUM(CASE WHEN status IN ('paid', 'shipped', 'delivered')
                THEN 1 ELSE 0 END) AS paid_orders
FROM orders
GROUP BY customer_id
ORDER BY customer_id;
