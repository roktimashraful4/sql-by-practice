-- SBP-B03-C11-Q002-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q002 · Easy · Debug · A conversion rate of zero
-- model answer

SELECT ROUND(100.0 * (SELECT COUNT(DISTINCT member_id) FROM workouts)
                   / (SELECT COUNT(*) FROM members), 1) AS pct_worked_out;
