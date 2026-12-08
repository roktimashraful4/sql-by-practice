-- SBP-B03-C03-Q004-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q004 · Easy · Code · Members who never logged in
-- model answer

SELECT m.member_id, m.display_name
FROM members AS m
LEFT JOIN logins AS l ON l.member_id = m.member_id
WHERE l.login_id IS NULL
ORDER BY m.member_id;
