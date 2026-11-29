-- SBP-B01-C15-K001-S1
-- SQL by Practice, Book 01 · Chapter 15
-- case solution: Refund reconciliation

WITH collected AS (
    SELECT date_trunc('month', paid_at) AS month_start,
           COUNT(*)    AS payments,
           SUM(amount) AS collected
    FROM payments
    WHERE status = 'succeeded'
    GROUP BY date_trunc('month', paid_at)
),
refunded AS (
    SELECT date_trunc('month', refunded_at) AS month_start,
           COUNT(*)    AS refunds,
           SUM(amount) AS refunded
    FROM refunds
    WHERE status = 'succeeded'
    GROUP BY date_trunc('month', refunded_at)
)
SELECT c.month_start,
       c.payments,
       c.collected,
       COALESCE(r.refunds, 0)                   AS refunds,
       COALESCE(r.refunded, 0.00)               AS refunded,
       c.collected - COALESCE(r.refunded, 0.00) AS net_cash
FROM collected AS c
LEFT JOIN refunded AS r ON r.month_start = c.month_start
ORDER BY c.month_start;
