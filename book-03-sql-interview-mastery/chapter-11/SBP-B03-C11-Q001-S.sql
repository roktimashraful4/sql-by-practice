-- SBP-B03-C11-Q001-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q001 · Easy · Debug · Five recent logins
-- model answer

SELECT login_id, member_id, logged_in_at
FROM logins
ORDER BY logged_in_at DESC, login_id DESC
LIMIT 5;
