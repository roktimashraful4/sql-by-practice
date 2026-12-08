-- SBP-B03-C04-Q012-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q012 · Medium · Code · Logins by weekday
-- model answer

SELECT EXTRACT(ISODOW FROM logged_in_at) AS iso_weekday,
       to_char(logged_in_at, 'Dy') AS day_name,
       COUNT(*) AS logins
FROM logins
GROUP BY 1, 2
ORDER BY 1;
