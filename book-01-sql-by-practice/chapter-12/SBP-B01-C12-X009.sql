-- SBP-B01-C12-X009
-- SQL by Practice, Book 01 · Chapter 12
-- worked example: a combined contact list with its source

SELECT email, 'customer' AS source FROM customers
UNION ALL
SELECT email, 'summer'   FROM summer_campaign
ORDER BY email, source;
