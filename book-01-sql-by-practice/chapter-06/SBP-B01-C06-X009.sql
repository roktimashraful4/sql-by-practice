-- SBP-B01-C06-X009
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: one moment, three calendars

SELECT order_id,
       ordered_at,
       ordered_at AT TIME ZONE 'America/New_York' AS new_york_time,
       ordered_at AT TIME ZONE 'Asia/Dhaka'       AS dhaka_time
FROM orders
WHERE order_id = 1003;
