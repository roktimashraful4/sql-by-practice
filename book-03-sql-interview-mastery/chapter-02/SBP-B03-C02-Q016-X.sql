-- SBP-B03-C02-Q016-X
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q016 · Medium · Code · A comparison that treats NULL as a value
-- the wrong answer the text discusses

SELECT COUNT(*) AS referred_by_someone_else
FROM members
WHERE referred_by <> 301;
