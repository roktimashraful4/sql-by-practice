-- SBP-B01-C08-K001-S1
-- SQL by Practice, Book 01 · Chapter 08
-- case solution: Category performance

SELECT p.category_id,
       SUM(oi.quantity) AS units,
       SUM(oi.quantity * oi.unit_price) AS line_value,
       SUM(CASE WHEN oi.unit_price >= 100
                THEN oi.quantity * oi.unit_price ELSE 0 END)
           AS big_ticket_value,
       ROUND(100.0 * SUM(CASE WHEN oi.unit_price >= 100
                              THEN oi.quantity * oi.unit_price ELSE 0 END)
                   / SUM(oi.quantity * oi.unit_price), 1)
           AS big_ticket_pct
FROM order_items AS oi
JOIN orders   AS o ON o.order_id   = oi.order_id
JOIN products AS p ON p.product_id = oi.product_id
WHERE o.status <> 'canceled'
GROUP BY p.category_id
HAVING COUNT(*) >= 3
ORDER BY line_value DESC, p.category_id;
