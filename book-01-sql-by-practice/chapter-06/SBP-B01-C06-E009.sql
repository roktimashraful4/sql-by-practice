-- SBP-B01-C06-E009
-- SQL by Practice, Book 01 · Chapter 06
-- exercise solution: Dates for the New York team

SELECT order_id,
       ordered_at,
       CAST(ordered_at AT TIME ZONE 'America/New_York' AS date)
           AS new_york_date
FROM orders
WHERE ordered_at >= '2026-01-01 00:00:00+00'
  AND ordered_at <  '2026-02-01 00:00:00+00'
ORDER BY ordered_at, order_id;
