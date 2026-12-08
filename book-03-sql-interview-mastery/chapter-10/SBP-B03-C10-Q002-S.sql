-- SBP-B03-C10-Q002-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q002 · Medium · Code · Did February's signups stick around
-- model answer

SELECT COUNT(*) AS february_signups,
       COUNT(*) FILTER (WHERE EXISTS (
         SELECT 1 FROM logins AS l
         WHERE l.member_id = m.member_id
           AND l.logged_in_at >= '2026-03-01'
           AND l.logged_in_at <  '2026-04-01')) AS active_in_march
FROM members AS m
WHERE m.signed_up_at >= '2026-02-01'
  AND m.signed_up_at <  '2026-03-01';
