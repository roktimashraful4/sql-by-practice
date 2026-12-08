-- SBP-B02-C12-E005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E005 · Hard · Is every order paid?
-- solution

WITH items AS (
    SELECT order_id, SUM(quantity * unit_price) AS items FROM order_items
    GROUP BY order_id
),
paid AS (
    SELECT order_id, SUM(amount) AS paid
    FROM payments WHERE status = 'succeeded' GROUP BY order_id
),
refunded AS (
    SELECT p.order_id, SUM(r.amount) AS refunded
    FROM refunds AS r JOIN payments AS p ON p.payment_id = r.payment_id
    WHERE r.status = 'succeeded'
    GROUP BY p.order_id
)
SELECT o.order_id, o.status, i.items,
       COALESCE(p.paid, 0) AS paid,
       COALESCE(r.refunded, 0) AS refunded,
       i.items - COALESCE(p.paid, 0) AS balance,
       CASE WHEN o.status = 'canceled'               THEN 'canceled'
            WHEN COALESCE(p.paid, 0) = 0             THEN 'unpaid'
            WHEN COALESCE(p.paid, 0) < i.items       THEN 'part paid'
            WHEN COALESCE(r.refunded, 0) > 0
                THEN 'paid, partly refunded'
            ELSE 'paid in full' END AS payment_state
FROM orders AS o
JOIN items AS i ON i.order_id = o.order_id
LEFT JOIN paid     AS p ON p.order_id = o.order_id
LEFT JOIN refunded AS r ON r.order_id = o.order_id
ORDER BY o.order_id;
