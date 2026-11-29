-- SBP-B01-C08-D003-E1
-- SQL by Practice, Book 01 · Chapter 08
-- SQL Detective evidence: Every payment is a success

SELECT COUNT(status) AS successful,
       COUNT(*)      AS attempts
FROM payments;
