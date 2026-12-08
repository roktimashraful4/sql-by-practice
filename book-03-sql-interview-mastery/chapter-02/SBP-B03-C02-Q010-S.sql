-- SBP-B03-C02-Q010-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q010 · Easy · Code · Members with no country
-- model answer

SELECT member_id, display_name
FROM members
WHERE country IS NULL
ORDER BY member_id;
