-- SBP-B01-C13-E004
-- SQL by Practice, Book 01 · Chapter 13
-- exercise solution: Payments step

WITH paid_totals AS (
    SELECT order_id, SUM(amount) AS paid
    FROM payments
    WHERE status = 'succeeded'
    GROUP BY order_id
)
SELECT order_id, paid
FROM paid_totals
WHERE paid > 150
ORDER BY order_id;
