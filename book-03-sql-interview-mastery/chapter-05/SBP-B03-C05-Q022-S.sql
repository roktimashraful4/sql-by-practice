-- SBP-B03-C05-Q022-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q022 · Hard · Predict · A correlated subquery that finds nothing
-- model answer

SELECT (SELECT MAX(logged_in_at) FROM logins AS l
        WHERE l.member_id = m.member_id) AS last_login,
       (SELECT COUNT(*) FROM logins AS l
        WHERE l.member_id = m.member_id) AS login_count
FROM members AS m
WHERE m.member_id = 305;
