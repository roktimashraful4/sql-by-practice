-- SBP-B03-C08-Q009-S
-- SQL Interview Mastery (Book 03) · Chapter 08
-- Q009 · Medium · Debug · A date filter that skips the index
-- model answer

SELECT (SELECT COUNT(*) FROM logins
        WHERE logged_in_at::date = DATE '2026-03-05') AS cast_filter,
       (SELECT COUNT(*) FROM logins
        WHERE logged_in_at >= '2026-03-05' AND logged_in_at < '2026-03-06') AS range_filter;
