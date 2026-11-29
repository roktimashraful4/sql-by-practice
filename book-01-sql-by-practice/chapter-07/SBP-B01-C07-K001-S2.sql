-- SBP-B01-C07-K001-S2
-- SQL by Practice, Book 01 · Chapter 07
-- case solution: Weekly sales

SELECT SUM(amount) AS all_successful
FROM payments
WHERE status = 'succeeded';
