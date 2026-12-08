-- SBP-B03-C02-Q016-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q016 · Medium · Code · A comparison that treats NULL as a value
-- model answer

SELECT COUNT(*) AS not_referred_by_301
FROM members
WHERE referred_by IS DISTINCT FROM 301;
