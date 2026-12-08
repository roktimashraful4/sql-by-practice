-- SBP-B03-C02-Q018-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q018 · Medium · Code · COALESCE for display, not for counting
-- model answer

SELECT COALESCE(country, '(unknown)') AS country,
       COUNT(*) AS members
FROM members
GROUP BY 1
ORDER BY 1;
