-- SBP-B01-C12-E003
-- SQL by Practice, Book 01 · Chapter 12
-- exercise solution: Both campaigns

SELECT email FROM spring_campaign
INTERSECT
SELECT email FROM summer_campaign
ORDER BY email;
