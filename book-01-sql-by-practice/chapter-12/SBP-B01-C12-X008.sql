-- SBP-B01-C12-X008
-- SQL by Practice, Book 01 · Chapter 12
-- worked example: mismatched column types
-- This statement is expected to FAIL; the book shows the error it raises.

SELECT customer_id FROM customers
UNION ALL
SELECT email FROM summer_campaign;
