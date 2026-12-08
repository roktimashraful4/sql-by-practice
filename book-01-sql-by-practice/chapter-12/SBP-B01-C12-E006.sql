-- SBP-B01-C12-E006
-- SQL by Practice, Book 01 · Chapter 12
-- exercise solution: Labeled contacts

SELECT email, 'summer' AS source FROM summer_campaign
UNION ALL
SELECT email, 'customer' FROM customers
ORDER BY email, source;
