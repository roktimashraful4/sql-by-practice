-- SBP-B03-C03-Q025-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q025 · Hard · Code · Daily logins with zero days
-- model answer

SELECT d::date AS day, COUNT(l.login_id) AS logins
FROM generate_series(DATE '2026-03-01', DATE '2026-03-14',
                     INTERVAL '1 day') AS d
LEFT JOIN logins AS l
       ON l.member_id = 301
      AND l.logged_in_at >= d
      AND l.logged_in_at < d + INTERVAL '1 day'
GROUP BY d
ORDER BY d;
