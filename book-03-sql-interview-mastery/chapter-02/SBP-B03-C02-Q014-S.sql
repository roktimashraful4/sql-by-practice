-- SBP-B03-C02-Q014-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q014 · Medium · Predict · NOT IN with a NULL in the list
-- model answer

SELECT member_id
FROM members
WHERE country NOT IN ('US', NULL);
