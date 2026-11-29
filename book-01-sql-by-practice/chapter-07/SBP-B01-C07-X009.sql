-- SBP-B01-C07-X009
-- SQL by Practice, Book 01 · Chapter 07
-- worked example: a column that's neither grouped nor aggregated
-- This statement is expected to FAIL; the book shows the error it raises.

SELECT status,
       order_id,
       COUNT(*) AS order_count
FROM orders
GROUP BY status;
