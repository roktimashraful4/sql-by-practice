-- SBP-B02-C09-E007-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E007 · Medium · From signup to first order
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS never
FROM customers AS c
WHERE NOT EXISTS (SELECT 1
                  FROM orders AS o
                  WHERE o.customer_id = c.customer_id
                    AND o.status <> 'canceled');
