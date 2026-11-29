-- SBP-B01-C16-X005
-- SQL by Practice, Book 01 · Chapter 16
-- worked example: the Q1 management report

WITH months AS (
    SELECT generate_series(TIMESTAMPTZ '2026-01-01 00:00:00+00',
                           TIMESTAMPTZ '2026-03-01 00:00:00+00',
                           INTERVAL '1 month') AS month_start
),
qualifying_orders AS (
    SELECT order_id, customer_id,
           date_trunc('month', ordered_at) AS month_start
    FROM orders
    WHERE status <> 'canceled'
      AND ordered_at >= '2026-01-01 00:00:00+00'
      AND ordered_at <  '2026-04-01 00:00:00+00'
),
line_values AS (
    SELECT order_id, SUM(quantity * unit_price) AS line_value
    FROM order_items
    GROUP BY order_id
),
order_metrics AS (
    SELECT q.month_start,
           COUNT(*)                      AS orders,
           COUNT(DISTINCT q.customer_id) AS ordering_customers,
           SUM(lv.line_value)            AS gross_order_value
    FROM qualifying_orders AS q
    JOIN line_values AS lv ON lv.order_id = q.order_id
    GROUP BY q.month_start
),
cash_in AS (
    SELECT date_trunc('month', paid_at) AS month_start,
           SUM(amount) AS collected
    FROM payments
    WHERE status = 'succeeded'
      AND paid_at >= '2026-01-01 00:00:00+00'
      AND paid_at <  '2026-04-01 00:00:00+00'
    GROUP BY date_trunc('month', paid_at)
),
cash_out AS (
    SELECT date_trunc('month', refunded_at) AS month_start,
           SUM(amount) AS refunded
    FROM refunds
    WHERE status = 'succeeded'
      AND refunded_at >= '2026-01-01 00:00:00+00'
      AND refunded_at <  '2026-04-01 00:00:00+00'
    GROUP BY date_trunc('month', refunded_at)
)
SELECT CAST(m.month_start AS date)              AS month,
       COALESCE(om.orders, 0)                   AS orders,
       COALESCE(om.ordering_customers, 0)       AS customers,
       COALESCE(om.gross_order_value, 0.00)     AS gross_value,
       COALESCE(ci.collected, 0.00)             AS collected,
       COALESCE(co.refunded, 0.00)              AS refunded,
       COALESCE(ci.collected, 0.00)
         - COALESCE(co.refunded, 0.00)          AS net_cash
FROM months AS m
LEFT JOIN order_metrics AS om ON om.month_start = m.month_start
LEFT JOIN cash_in       AS ci ON ci.month_start = m.month_start
LEFT JOIN cash_out      AS co ON co.month_start = m.month_start
ORDER BY m.month_start;
