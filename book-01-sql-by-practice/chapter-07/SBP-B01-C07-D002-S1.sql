-- SBP-B01-C07-D002-S1
-- SQL by Practice, Book 01 · Chapter 07
-- SQL Detective: The blank net cash

SELECT COALESCE((SELECT SUM(amount) FROM payments
                 WHERE status = 'succeeded'
                   AND paid_at >= '2026-01-01 00:00:00+00'
                   AND paid_at <  '2026-02-01 00:00:00+00'), 0)
     - COALESCE((SELECT SUM(amount) FROM refunds
                 WHERE status = 'succeeded'
                   AND refunded_at >= '2026-01-01 00:00:00+00'
                   AND refunded_at <  '2026-02-01 00:00:00+00'), 0)
       AS net_cash;
