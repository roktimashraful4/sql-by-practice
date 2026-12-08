-- SBP-B03-C02-Q010-X
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q010 · Easy · Code · Members with no country
-- the wrong answer the text discusses

SELECT COUNT(country) AS with_country,
       COUNT(*) AS all_members
FROM members;
