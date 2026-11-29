-- SBP-B01-C16-K001-S1
-- SQL by Practice, Book 01 · Chapter 16
-- case solution: Monthly management report

WITH months AS (
    SELECT generate_series(TIMESTAMPTZ '2026-01-01 00:00:00+00',
                           TIMESTAMPTZ '2026-03-01 00:00:00+00',
                           INTERVAL '1 month') AS month_start
),
cohort_orders AS (
    SELECT order_id, date_trunc('month', ordered_at) AS month_start
    FROM orders
    WHERE status <> 'canceled'
      AND ordered_at >= '2026-01-01 00:00:00+00'
      AND ordered_at <  '2026-04-01 00:00:00+00'
),
line_values AS (
    SELECT order_id, SUM(quantity * unit_price) AS gross_value
    FROM order_items
    GROUP BY order_id
),
paid AS (
    SELECT order_id, SUM(amount) AS collected
    FROM payments
    WHERE status = 'succeeded'
      AND paid_at < '2026-04-01 00:00:00+00'
    GROUP BY order_id
),
refunded AS (
    SELECT p.order_id, SUM(r.amount) AS refunded
    FROM refunds AS r
    JOIN payments AS p ON p.payment_id = r.payment_id
    WHERE r.status = 'succeeded'
      AND r.refunded_at < '2026-04-01 00:00:00+00'
    GROUP BY p.order_id
),
order_money AS (
    SELECT co.month_start,
           lv.gross_value,
           COALESCE(pd.collected, 0.00) AS collected,
           COALESCE(rf.refunded, 0.00)  AS refunded
    FROM cohort_orders AS co
    JOIN line_values   AS lv ON lv.order_id = co.order_id
    LEFT JOIN paid     AS pd ON pd.order_id = co.order_id
    LEFT JOIN refunded AS rf ON rf.order_id = co.order_id
)
SELECT CAST(m.month_start AS date)                AS month,
       COUNT(om.gross_value)                      AS orders,
       COALESCE(SUM(om.gross_value), 0.00)        AS gross_value,
       COALESCE(SUM(om.collected), 0.00)          AS collected,
       COALESCE(SUM(om.refunded), 0.00)           AS refunded,
       COALESCE(SUM(om.collected - om.refunded), 0.00) AS net_receipts,
       COALESCE(SUM(om.gross_value - om.collected), 0.00) AS outstanding
FROM months AS m
LEFT JOIN order_money AS om ON om.month_start = m.month_start
GROUP BY m.month_start
ORDER BY m.month_start;
