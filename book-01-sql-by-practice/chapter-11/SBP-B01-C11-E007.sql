-- SBP-B01-C11-E007
-- SQL by Practice, Book 01 · Chapter 11
-- exercise solution: See the trap for yourself

SELECT customer_id, name
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM email_optouts)
ORDER BY customer_id;
