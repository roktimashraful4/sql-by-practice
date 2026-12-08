-- SBP-B01-C12-E008
-- SQL by Practice, Book 01 · Chapter 12
-- exercise solution: Counting copies

SELECT email FROM spring_campaign
INTERSECT ALL
SELECT email FROM summer_campaign
ORDER BY email;
