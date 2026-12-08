-- SBP-B03-C02-Q027-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q027 · Medium · Predict · DISTINCT on two columns
-- model answer

SELECT COUNT(*) AS member_days
FROM (SELECT DISTINCT member_id, logged_in_at::date
      FROM logins) AS pairs;
