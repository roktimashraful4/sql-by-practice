-- SBP-B03-C11-Q005-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q005 · Medium · Debug · Everyone has at least one workout
-- model answer

SELECT COUNT(*) FILTER (WHERE workouts_counted_as_rows = 1) AS show_one_with_count_star,
       COUNT(*) FILTER (WHERE workouts = 0) AS really_zero
FROM (SELECT m.member_id,
             COUNT(*) AS workouts_counted_as_rows,
             COUNT(w.workout_id) AS workouts
      FROM members AS m
      LEFT JOIN workouts AS w ON w.member_id = m.member_id
      GROUP BY m.member_id) AS per_member;
