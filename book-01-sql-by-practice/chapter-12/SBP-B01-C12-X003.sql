-- SBP-B01-C12-X003
-- SQL by Practice, Book 01 · Chapter 12
-- worked example: every email sent, both campaigns

SELECT email FROM spring_campaign
UNION ALL
SELECT email FROM summer_campaign
ORDER BY email;
