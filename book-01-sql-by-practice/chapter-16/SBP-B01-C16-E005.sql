-- SBP-B01-C16-E005
-- SQL by Practice, Book 01 · Chapter 16
-- exercise solution: March net cash

WITH cash_in AS (
    SELECT COALESCE(SUM(amount), 0.00) AS collected
    FROM payments
    WHERE status = 'succeeded'
      AND paid_at >= '2026-03-01 00:00:00+00'
      AND paid_at <  '2026-04-01 00:00:00+00'
),
cash_out AS (
    SELECT COALESCE(SUM(amount), 0.00) AS refunded
    FROM refunds
    WHERE status = 'succeeded'
      AND refunded_at >= '2026-03-01 00:00:00+00'
      AND refunded_at <  '2026-04-01 00:00:00+00'
)
SELECT ci.collected, co.refunded, ci.collected - co.refunded AS net_cash
FROM cash_in AS ci
CROSS JOIN cash_out AS co;
