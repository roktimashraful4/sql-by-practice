-- SBP-B01-C15-E007
-- SQL by Practice, Book 01 · Chapter 15
-- exercise solution: Cash and refunds by month

WITH collected AS (
    SELECT date_trunc('month', paid_at) AS month_start,
           SUM(amount) AS collected
    FROM payments
    WHERE status = 'succeeded'
    GROUP BY date_trunc('month', paid_at)
),
refunded AS (
    SELECT date_trunc('month', refunded_at) AS month_start,
           SUM(amount) AS refunded
    FROM refunds
    WHERE status = 'succeeded'
    GROUP BY date_trunc('month', refunded_at)
)
SELECT c.month_start,
       c.collected,
       COALESCE(r.refunded, 0.00)               AS refunded,
       c.collected - COALESCE(r.refunded, 0.00) AS net_cash
FROM collected AS c
LEFT JOIN refunded AS r ON r.month_start = c.month_start
ORDER BY c.month_start;
