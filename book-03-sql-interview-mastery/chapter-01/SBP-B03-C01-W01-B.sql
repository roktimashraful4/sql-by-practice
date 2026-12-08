-- SBP-B03-C01-W01-B
-- SQL Interview Mastery (Book 03) · Chapter 01
-- worked example
-- additional query in the answer

SELECT s.member_id,
       (SELECT MAX(l.logged_in_at)::date FROM logins AS l
        WHERE l.member_id = s.member_id) AS last_login
FROM subscriptions AS s
WHERE s.started_on <= DATE '2026-03-14'
  AND (s.ended_on IS NULL OR s.ended_on > DATE '2026-03-14')
  AND NOT EXISTS (SELECT 1 FROM logins AS l
                  WHERE l.member_id = s.member_id
                    AND l.logged_in_at >= '2026-03-08'
                    AND l.logged_in_at <  '2026-03-15')
ORDER BY last_login NULLS FIRST, s.member_id;
