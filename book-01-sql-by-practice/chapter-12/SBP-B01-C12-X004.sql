-- SBP-B01-C12-X004
-- SQL by Practice, Book 01 · Chapter 12
-- worked example: every address we emailed, once each

SELECT email FROM spring_campaign
UNION
SELECT email FROM summer_campaign
ORDER BY email;
