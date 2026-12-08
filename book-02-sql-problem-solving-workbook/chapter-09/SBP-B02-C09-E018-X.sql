-- SBP-B02-C09-E018-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E018 · Hard · Reordered within 30 days
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS quick
FROM (SELECT ordered_at::date AS this_order,
             LEAD(ordered_at::date) OVER (PARTITION BY customer_id
                                          ORDER BY ordered_at) AS next_order
      FROM orders
      WHERE status <> 'canceled') AS t
WHERE next_order - this_order <= 30;
