-- SBP-B02-C12-E020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E020 · Expert · What to reorder
-- solution

WITH stock AS (
    SELECT product_id, SUM(on_hand - reserved) AS available
    FROM inventory GROUP BY product_id
),
sales AS (
    SELECT oi.product_id, SUM(oi.quantity) AS sold
    FROM order_items AS oi
    JOIN orders AS o ON o.order_id = oi.order_id
    WHERE o.status <> 'canceled'
      AND o.ordered_at >= TIMESTAMPTZ '2026-01-01 00:00:00+00'
      AND o.ordered_at <  TIMESTAMPTZ '2026-04-01 00:00:00+00'
    GROUP BY oi.product_id
),
rates AS (
    SELECT p.product_id, p.name,
           COALESCE(s.available, 0) AS available,
           COALESCE(x.sold, 0) AS sold_q1,
           COALESCE(x.sold, 0) / (90 / 7.0) AS per_week
    FROM products AS p
    LEFT JOIN stock AS s ON s.product_id = p.product_id
    LEFT JOIN sales AS x ON x.product_id = p.product_id
    WHERE p.active
)
SELECT product_id, name, available, sold_q1,
       ROUND(per_week, 2) AS per_week,
       ROUND(available / NULLIF(per_week, 0), 1) AS weeks_cover,
       (available / NULLIF(per_week, 0) < 4) IS TRUE
           OR (sold_q1 > 0 AND available = 0) AS reorder
FROM rates
ORDER BY available / NULLIF(per_week, 0) NULLS LAST, product_id;
