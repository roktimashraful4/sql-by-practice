-- SBP-B03-C04-Q008-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q008 · Easy · Code · Members with five or more logins
-- model answer

SELECT member_id, COUNT(*) AS logins
FROM logins
GROUP BY member_id
HAVING COUNT(*) >= 5
ORDER BY logins DESC, member_id;
