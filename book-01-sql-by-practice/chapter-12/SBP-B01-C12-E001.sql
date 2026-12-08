-- SBP-B01-C12-E001
-- SQL by Practice, Book 01 · Chapter 12
-- exercise solution: Every send

SELECT email FROM spring_campaign
UNION ALL
SELECT email FROM summer_campaign
ORDER BY email;
