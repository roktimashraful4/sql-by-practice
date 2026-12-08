-- SBP-B03-C05-Q009-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q009 · Medium · Code · Each member's latest login
-- model answer

SELECT m.member_id,
       (SELECT MAX(l.logged_in_at)
        FROM logins AS l
        WHERE l.member_id = m.member_id) AS last_login
FROM members AS m
ORDER BY m.member_id;
