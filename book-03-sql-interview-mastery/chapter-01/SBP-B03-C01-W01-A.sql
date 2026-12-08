-- SBP-B03-C01-W01-A
-- SQL Interview Mastery (Book 03) · Chapter 01
-- worked example
-- setup step of the answer

SELECT s.member_id, MAX(l.logged_in_at)::date AS last_login
FROM subscriptions AS s
LEFT JOIN logins AS l ON l.member_id = s.member_id
WHERE s.ended_on IS NULL
GROUP BY s.member_id
HAVING MAX(l.logged_in_at) < '2026-03-08'
ORDER BY s.member_id;
