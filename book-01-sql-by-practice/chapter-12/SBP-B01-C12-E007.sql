-- SBP-B01-C12-E007
-- SQL by Practice, Book 01 · Chapter 12
-- exercise solution

SELECT email FROM spring_campaign
UNION
SELECT email FROM summer_campaign
ORDER BY email DESC;
