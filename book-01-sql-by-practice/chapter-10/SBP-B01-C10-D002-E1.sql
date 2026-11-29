-- SBP-B01-C10-D002-E1
-- SQL by Practice, Book 01 · Chapter 10
-- SQL Detective evidence: The $200 that vanished

SELECT SUM(DISTINCT amount) AS collected
FROM payments
WHERE status = 'succeeded';
