-- SBP-B02-C09-E002-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E002 · Easy · Northstar orders by month
-- solution

SELECT date_trunc('month', o.ordered_at)::date AS month,
       COUNT(DISTINCT o.order_id) AS orders,
       SUM(oi.quantity * oi.unit_price) AS item_value
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.status <> 'canceled'
GROUP BY date_trunc('month', o.ordered_at)
ORDER BY month;
