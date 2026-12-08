-- SBP-B03-C02-Q030-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q030 · Easy · Predict · Distinct countries, counted two ways
-- model answer

SELECT (SELECT COUNT(*)
        FROM (SELECT DISTINCT country FROM members) AS d) AS distinct_rows,
       COUNT(DISTINCT country) AS counted_countries
FROM members;
