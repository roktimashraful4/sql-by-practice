-- SBP-B03-C10-Q004-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q004 · Hard · Code · Paying but not showing up
-- model answer

SELECT s.member_id, m.display_name, s.plan,
       (SELECT MAX(l.logged_in_at)::date FROM logins AS l
        WHERE l.member_id = s.member_id) AS last_login
FROM subscriptions AS s
JOIN members AS m ON m.member_id = s.member_id
WHERE s.started_on <= DATE '2026-03-14'
  AND (s.ended_on IS NULL OR s.ended_on > DATE '2026-03-14')
  AND NOT EXISTS (SELECT 1 FROM logins AS l
                  WHERE l.member_id = s.member_id
                    AND l.logged_in_at >= '2026-03-08'
                    AND l.logged_in_at <  '2026-03-15')
ORDER BY last_login NULLS FIRST, s.member_id;
