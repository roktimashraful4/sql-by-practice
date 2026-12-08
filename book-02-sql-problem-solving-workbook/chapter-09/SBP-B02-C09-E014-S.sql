-- SBP-B02-C09-E014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E014 · Hard · Northstar retention by first-order month
-- solution

WITH real_orders AS (
    SELECT customer_id, order_id,
           date_trunc('month', ordered_at)::date AS month
    FROM orders
    WHERE status <> 'canceled'
),
cohorts AS (
    SELECT customer_id, MIN(month) AS cohort FROM real_orders
    GROUP BY customer_id
),
offsets AS (
    SELECT c.cohort, r.customer_id, r.order_id,
           (EXTRACT(YEAR FROM age(r.month, c.cohort)) * 12
            + EXTRACT(MONTH FROM age(r.month, c.cohort)))::int AS month_offset
    FROM real_orders AS r
    JOIN cohorts AS c ON c.customer_id = r.customer_id
),
month0_repeaters AS (
    SELECT customer_id FROM offsets WHERE month_offset = 0
    GROUP BY customer_id HAVING COUNT(*) >= 2
)
SELECT o.cohort,
       COUNT(DISTINCT o.customer_id) AS customers,
       COUNT(DISTINCT o.customer_id) FILTER (
           WHERE o.customer_id IN (SELECT customer_id FROM month0_repeaters))
               AS month_0,
       COUNT(DISTINCT o.customer_id) FILTER (WHERE o.month_offset = 1)
           AS month_1,
       COUNT(DISTINCT o.customer_id) FILTER (WHERE o.month_offset = 2)
           AS month_2
FROM offsets AS o
GROUP BY o.cohort
ORDER BY o.cohort;
