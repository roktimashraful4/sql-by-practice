-- SBP-B01-C11-D001-S1
-- SQL by Practice, Book 01 · Chapter 11
-- SQL Detective: The empty email list

SELECT c.customer_id, c.email
FROM customers AS c
WHERE EXISTS (SELECT 1 FROM orders AS o
              WHERE o.customer_id = c.customer_id)
  AND NOT EXISTS (SELECT 1 FROM email_optouts AS x
                  WHERE x.customer_id = c.customer_id)
ORDER BY c.customer_id;
