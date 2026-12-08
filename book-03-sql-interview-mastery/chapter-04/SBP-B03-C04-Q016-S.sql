-- SBP-B03-C04-Q016-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q016 · Medium · Code · Median workout length
-- model answer

SELECT percentile_cont(0.5) WITHIN GROUP (ORDER BY minutes) AS median_cont,
       percentile_disc(0.5) WITHIN GROUP (ORDER BY minutes) AS median_disc,
       ROUND(AVG(minutes), 2) AS mean
FROM workouts;
