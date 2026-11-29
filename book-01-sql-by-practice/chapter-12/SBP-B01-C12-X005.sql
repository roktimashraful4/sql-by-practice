-- SBP-B01-C12-X005
-- SQL by Practice, Book 01 · Chapter 12
-- worked example: addresses in both campaigns

SELECT email FROM spring_campaign
INTERSECT
SELECT email FROM summer_campaign
ORDER BY email;
