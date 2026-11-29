-- SBP-B01-C16-X007
-- SQL by Practice, Book 01 · Chapter 16
-- worked example: check 1: totals from the source tables

SELECT (SELECT SUM(amount) FROM payments
        WHERE status = 'succeeded'
          AND paid_at >= '2026-01-01 00:00:00+00'
          AND paid_at <  '2026-04-01 00:00:00+00') AS collected_q1,
       (SELECT SUM(amount) FROM refunds
        WHERE status = 'succeeded'
          AND refunded_at >= '2026-01-01 00:00:00+00'
          AND refunded_at <  '2026-04-01 00:00:00+00') AS refunded_q1,
       (SELECT COUNT(*) FROM orders
        WHERE status <> 'canceled'
          AND ordered_at >= '2026-01-01 00:00:00+00'
          AND ordered_at <  '2026-04-01 00:00:00+00') AS orders_q1;
