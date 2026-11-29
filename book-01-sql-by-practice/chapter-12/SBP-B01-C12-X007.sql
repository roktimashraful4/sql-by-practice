-- SBP-B01-C12-X007
-- SQL by Practice, Book 01 · Chapter 12
-- worked example: EXCEPT ALL: sends without a matching summer send

SELECT email FROM spring_campaign
EXCEPT ALL
SELECT email FROM summer_campaign
ORDER BY email;
