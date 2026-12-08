-- SBP-B03-C04-Q005-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q005 · Easy · Predict · Logins or members who logged in
-- model answer

SELECT COUNT(*) AS logins,
       COUNT(DISTINCT member_id) AS members_who_logged_in
FROM logins;
