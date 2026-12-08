-- SBP-B03-C11-Q016-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q016 · Hard · Debug · March's first week starts in February
-- model answer

SELECT (date_trunc('week', logged_in_at + INTERVAL '1 day') - INTERVAL '1 day')::date AS week_starting,
       COUNT(*) AS logins
FROM logins
GROUP BY 1
ORDER BY 1;
