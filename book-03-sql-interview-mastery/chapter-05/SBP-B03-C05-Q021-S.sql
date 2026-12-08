-- SBP-B03-C05-Q021-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q021 · Hard · Code · A calendar two ways
-- model answer

SELECT COUNT(*) AS days, MIN(d)::date AS first_day, MAX(d)::date AS last_day
FROM generate_series(DATE '2026-03-01', DATE '2026-03-31', INTERVAL '1 day') AS d;
