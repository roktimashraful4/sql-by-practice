-- SBP-B01-C15-K001-S2
-- SQL by Practice, Book 01 · Chapter 15
-- case solution: Refund reconciliation

WITH totals AS (
    SELECT (SELECT SUM(amount) FROM payments
            WHERE status = 'succeeded') AS all_collected,
           (SELECT SUM(amount) FROM refunds
            WHERE status = 'succeeded') AS all_refunded
)
SELECT all_collected,
       all_refunded,
       all_collected - all_refunded AS quarter_net_cash
FROM totals;
