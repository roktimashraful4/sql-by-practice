-- SBP-B01-C11-X010
-- SQL by Practice, Book 01 · Chapter 11
-- worked example: the same question with NOT EXISTS

SELECT c.customer_id, c.name
FROM customers AS c
WHERE NOT EXISTS (SELECT 1
                  FROM email_optouts AS x
                  WHERE x.customer_id = c.customer_id)
ORDER BY c.customer_id;
