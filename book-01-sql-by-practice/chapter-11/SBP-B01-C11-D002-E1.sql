-- SBP-B01-C11-D002-E1
-- SQL by Practice, Book 01 · Chapter 11
-- SQL Detective evidence: The query that wanted one order
-- This statement is expected to FAIL; the book shows the error it raises.

SELECT c.name,
       (SELECT o.order_id
        FROM orders AS o
        WHERE o.customer_id = c.customer_id) AS order_id
FROM customers AS c;
