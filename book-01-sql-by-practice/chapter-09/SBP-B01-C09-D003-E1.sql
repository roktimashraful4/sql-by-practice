-- SBP-B01-C09-D003-E1
-- SQL by Practice, Book 01 · Chapter 09
-- SQL Detective evidence: Twelve customers

SELECT COUNT(*) AS customers_who_ordered
FROM customers AS c
JOIN orders AS o
  ON o.customer_id = c.customer_id;
