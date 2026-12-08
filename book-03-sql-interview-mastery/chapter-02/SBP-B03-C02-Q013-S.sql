-- SBP-B03-C02-Q013-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q013 · Medium · Predict · NOT and a missing value
-- model answer

SELECT COUNT(*) AS not_us
FROM members
WHERE NOT (country = 'US');
