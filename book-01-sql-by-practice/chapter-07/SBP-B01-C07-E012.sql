-- SBP-B01-C07-E012
-- SQL by Practice, Book 01 · Chapter 07
-- exercise solution: Nothing to count

SELECT COUNT(*)                  AS refund_count,
       SUM(amount)               AS refunded,
       COALESCE(SUM(amount), 0)  AS refunded_or_zero
FROM refunds
WHERE payment_id = 7001;
