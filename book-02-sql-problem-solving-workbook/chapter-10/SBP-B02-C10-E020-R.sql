-- SBP-B02-C10-E020-R
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E020 · Expert · Merging a duplicate customer
-- additional step of the solution

SELECT c.conrelid::regclass::text AS table_name, c.conname AS constraint_name
FROM pg_constraint AS c
WHERE c.contype = 'f' AND c.confrelid = 'customers'::regclass
UNION ALL
SELECT col.table_name::text, '(no foreign key)'
FROM information_schema.columns AS col
WHERE col.column_name = 'customer_id'
  AND col.table_schema = 'public'
  AND col.table_name <> 'customers'
  AND col.table_name NOT IN (SELECT conrelid::regclass::text FROM pg_constraint
                             WHERE contype = 'f'
                               AND confrelid = 'customers'::regclass)
ORDER BY table_name;
