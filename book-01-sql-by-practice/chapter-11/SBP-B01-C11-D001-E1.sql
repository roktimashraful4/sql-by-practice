-- SBP-B01-C11-D001-E1
-- SQL by Practice, Book 01 · Chapter 11
-- SQL Detective evidence: The empty email list

SELECT c.customer_id, c.email
FROM customers AS c
WHERE c.customer_id IN (SELECT customer_id FROM orders)
  AND c.customer_id NOT IN (SELECT customer_id FROM email_optouts)
ORDER BY c.customer_id;
