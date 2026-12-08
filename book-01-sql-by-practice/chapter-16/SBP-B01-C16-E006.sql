-- SBP-B01-C16-E006
-- SQL by Practice, Book 01 · Chapter 16
-- exercise solution: The report, by category

WITH category_names AS (
    SELECT category_id, name AS category FROM categories
    UNION ALL
    SELECT NULL, 'Uncategorized'
),
category_sales AS (
    SELECT p.category_id, SUM(oi.quantity * oi.unit_price) AS gross_value
    FROM order_items AS oi
    JOIN orders   AS o ON o.order_id   = oi.order_id
    JOIN products AS p ON p.product_id = oi.product_id
    WHERE o.status <> 'canceled'
      AND o.ordered_at >= '2026-01-01 00:00:00+00'
      AND o.ordered_at <  '2026-04-01 00:00:00+00'
    GROUP BY p.category_id
)
SELECT cn.category,
       COALESCE(cs.gross_value, 0.00) AS gross_value,
       ROUND(100.0 * COALESCE(cs.gross_value, 0.00)
             / SUM(COALESCE(cs.gross_value, 0.00)) OVER (), 1)
           AS share_pct
FROM category_names AS cn
LEFT JOIN category_sales AS cs
  ON cs.category_id = cn.category_id
  OR (cs.category_id IS NULL AND cn.category_id IS NULL)
ORDER BY gross_value DESC, cn.category;
