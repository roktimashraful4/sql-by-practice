-- SBP-B01-C12-D002-E1
-- SQL by Practice, Book 01 · Chapter 12
-- SQL Detective evidence: The wrong new contacts

SELECT email FROM spring_campaign
EXCEPT
SELECT email FROM summer_campaign
ORDER BY email;
