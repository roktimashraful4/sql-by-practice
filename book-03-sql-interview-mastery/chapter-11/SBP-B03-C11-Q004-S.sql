-- SBP-B03-C11-Q004-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q004 · Medium · Debug · The first week is missing logins
-- model answer

SELECT COUNT(*) FILTER (WHERE logged_in_at BETWEEN '2026-03-01' AND '2026-03-07') AS with_between,
       COUNT(*) FILTER (WHERE logged_in_at >= '2026-03-01'
                          AND logged_in_at <  '2026-03-08') AS half_open
FROM logins;
