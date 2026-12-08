-- SBP-B01-C11-E008
-- SQL by Practice, Book 01 · Chapter 11
-- exercise solution: The safe opt-out filter

SELECT c.customer_id, c.name
FROM customers AS c
WHERE NOT EXISTS (SELECT 1
                  FROM email_optouts AS x
                  WHERE x.customer_id = c.customer_id)
ORDER BY c.customer_id;
