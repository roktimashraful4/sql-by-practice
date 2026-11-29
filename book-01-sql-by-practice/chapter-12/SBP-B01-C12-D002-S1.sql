-- SBP-B01-C12-D002-S1
-- SQL by Practice, Book 01 · Chapter 12
-- SQL Detective: The wrong new contacts

SELECT email FROM summer_campaign
EXCEPT
SELECT email FROM spring_campaign
ORDER BY email;
