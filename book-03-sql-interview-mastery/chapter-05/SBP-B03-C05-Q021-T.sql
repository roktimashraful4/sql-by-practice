-- SBP-B03-C05-Q021-T
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q021 · Hard · Code · A calendar two ways
-- additional query in the answer

WITH RECURSIVE cal AS (
    SELECT DATE '2026-03-01' AS d
    UNION ALL
    SELECT d + 1 FROM cal WHERE d < DATE '2026-03-31'
)
SELECT COUNT(*) AS days, MIN(d) AS first_day, MAX(d) AS last_day
FROM cal;
