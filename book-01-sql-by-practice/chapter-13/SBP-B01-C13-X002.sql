-- SBP-B01-C13-X002
-- SQL by Practice, Book 01 · Chapter 13
-- worked example: the reconciliation report as three named steps

WITH line_totals AS (
    SELECT order_id, SUM(quantity * unit_price) AS line_value
    FROM order_items
    GROUP BY order_id
),
paid_totals AS (
    SELECT order_id, SUM(amount) AS paid
    FROM payments
    WHERE status = 'succeeded'
    GROUP BY order_id
)
SELECT o.order_id,
       o.status,
       lt.line_value,
       COALESCE(pt.paid, 0.00) AS paid
FROM orders AS o
LEFT JOIN line_totals AS lt ON lt.order_id = o.order_id
LEFT JOIN paid_totals AS pt ON pt.order_id = o.order_id
ORDER BY o.order_id;
