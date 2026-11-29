-- SBP-B01-C12-X006
-- SQL by Practice, Book 01 · Chapter 12
-- worked example: spring, but not summer

SELECT email FROM spring_campaign
EXCEPT
SELECT email FROM summer_campaign
ORDER BY email;
