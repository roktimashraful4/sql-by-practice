-- SBP-B03-C04-Q017-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q017 · Medium · Code · Weekly active members
-- model answer

SELECT date_trunc('week', logged_in_at)::date AS week_starting,
       COUNT(DISTINCT member_id) AS active_members
FROM logins
GROUP BY 1
ORDER BY 1;
