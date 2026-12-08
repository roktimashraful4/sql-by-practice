-- SBP-B01-C10-E011
-- SQL by Practice, Book 01 · Chapter 10
-- exercise solution: Tickets per customer

SELECT c.customer_id, c.name,
       COUNT(t.ticket_id) AS tickets
FROM customers AS c
LEFT JOIN support_tickets AS t ON t.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY c.customer_id;
