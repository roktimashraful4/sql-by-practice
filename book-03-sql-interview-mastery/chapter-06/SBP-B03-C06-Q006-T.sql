-- SBP-B03-C06-Q006-T
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q006 · Medium · Code · Two longest workouts per activity
-- additional query in the answer

WITH r AS (
  SELECT ROW_NUMBER() OVER w AS rn, RANK() OVER w AS rk, DENSE_RANK() OVER w AS dr
  FROM workouts
  WINDOW w AS (PARTITION BY activity ORDER BY minutes DESC)
)
SELECT COUNT(*) FILTER (WHERE rn <= 2) AS row_number_rows,
       COUNT(*) FILTER (WHERE rk <= 2) AS rank_rows,
       COUNT(*) FILTER (WHERE dr <= 2) AS dense_rank_rows
FROM r;
