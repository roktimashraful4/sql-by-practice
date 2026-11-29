-- SBP-B01-C07-X007
-- SQL by Practice, Book 01 · Chapter 07
-- worked example: turning a missing total into zero on purpose

SELECT COALESCE(SUM(amount), 0) AS total_amount
FROM payments
WHERE order_id = 9999;
