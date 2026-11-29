-- SBP-B01-C11-X009
-- SQL by Practice, Book 01 · Chapter 11
-- worked example: NOT IN with a NULL in the list (wrong)

SELECT customer_id, name
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM email_optouts)
ORDER BY customer_id;
