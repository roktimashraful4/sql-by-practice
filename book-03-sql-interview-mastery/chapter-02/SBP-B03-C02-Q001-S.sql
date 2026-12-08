-- SBP-B03-C02-Q001-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q001 · Easy · Concept · What one row means
-- model answer

SELECT login_id, member_id, logged_in_at
FROM logins
WHERE member_id = 312
ORDER BY logged_in_at, login_id;
