-- SBP-B01-C07-D002-E1
-- SQL by Practice, Book 01 · Chapter 07
-- SQL Detective evidence: The blank net cash

SELECT (SELECT SUM(amount) FROM payments
        WHERE status = 'succeeded'
          AND paid_at >= '2026-01-01 00:00:00+00'
          AND paid_at <  '2026-02-01 00:00:00+00')
     - (SELECT SUM(amount) FROM refunds
        WHERE status = 'succeeded'
          AND refunded_at >= '2026-01-01 00:00:00+00'
          AND refunded_at <  '2026-02-01 00:00:00+00') AS net_cash;
