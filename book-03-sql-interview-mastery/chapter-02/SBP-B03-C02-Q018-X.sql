-- SBP-B03-C02-Q018-X
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q018 · Medium · Code · COALESCE for display, not for counting
-- the wrong answer the text discusses

SELECT COALESCE(country, '(unknown)') AS country,
       COUNT(country) AS members
FROM members
GROUP BY 1
ORDER BY 1
LIMIT 1;
