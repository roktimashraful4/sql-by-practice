-- SBP-B02-C09-E007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E007 · Medium · From signup to first order
-- solution

SELECT c.customer_id, c.name,
       c.created_at::date AS signed_up,
       MIN(o.ordered_at)::date AS first_order,
       MIN(o.ordered_at)::date - c.created_at::date AS days_to_first
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
                     AND o.status <> 'canceled'
GROUP BY c.customer_id, c.name, c.created_at
ORDER BY c.customer_id;
