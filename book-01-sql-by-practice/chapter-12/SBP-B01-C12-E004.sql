-- SBP-B01-C12-E004
-- SQL by Practice, Book 01 · Chapter 12
-- exercise solution: Spring only

SELECT email FROM spring_campaign
EXCEPT
SELECT email FROM summer_campaign
ORDER BY email;
