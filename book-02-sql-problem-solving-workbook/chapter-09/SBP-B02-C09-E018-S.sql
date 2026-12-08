-- SBP-B02-C09-E018-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E018 · Hard · Reordered within 30 days
-- solution

SELECT customer_id, order_id, ordered_on, next_order_on,
       next_order_on - ordered_on AS days_to_next,
       next_order_on - ordered_on <= 30 AS within_30
FROM (SELECT customer_id, order_id, ordered_at::date AS ordered_on,
             LEAD(ordered_at::date) OVER (PARTITION BY customer_id
                                          ORDER BY ordered_at) AS next_order_on
      FROM orders
      WHERE status <> 'canceled') AS o
ORDER BY customer_id, ordered_on;
