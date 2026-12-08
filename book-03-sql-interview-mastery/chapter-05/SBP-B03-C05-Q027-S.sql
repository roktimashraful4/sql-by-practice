-- SBP-B03-C05-Q027-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q027 · Hard · Code · Two most recent logins per member
-- model answer

SELECT m.member_id, recent.logged_in_at
FROM members AS m
JOIN LATERAL (SELECT l.logged_in_at
              FROM logins AS l
              WHERE l.member_id = m.member_id
              ORDER BY l.logged_in_at DESC, l.login_id DESC
              LIMIT 2) AS recent ON TRUE
ORDER BY m.member_id, recent.logged_in_at DESC;
