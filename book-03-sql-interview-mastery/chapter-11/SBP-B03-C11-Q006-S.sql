-- SBP-B03-C11-Q006-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q006 · Medium · Debug · Members vanished from the report
-- model answer

SELECT COUNT(*) AS members_listed,
       COUNT(*) FILTER (WHERE recent_logins = 0) AS with_zero
FROM (SELECT m.member_id, COUNT(l.login_id) AS recent_logins
      FROM members AS m
      LEFT JOIN logins AS l
             ON l.member_id = m.member_id
            AND l.logged_in_at >= '2026-03-10'
      GROUP BY m.member_id) AS per_member;
