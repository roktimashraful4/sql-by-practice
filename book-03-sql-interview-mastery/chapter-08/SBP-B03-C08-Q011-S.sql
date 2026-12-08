-- SBP-B03-C08-Q011-S
-- SQL Interview Mastery (Book 03) · Chapter 08
-- Q011 · Hard · Debug · The planner ignored my index
-- model answer

SELECT pg_typeof(4242) AS plain,
       pg_typeof(4242.0) AS with_decimal,
       pg_typeof('4242') AS quoted;
