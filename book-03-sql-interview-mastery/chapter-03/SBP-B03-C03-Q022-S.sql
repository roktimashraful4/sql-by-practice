-- SBP-B03-C03-Q022-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q022 · Medium · Code · Workouts during a challenge
-- model answer

SELECT c.title, COUNT(w.workout_id) AS workouts_during
FROM challenges AS c
LEFT JOIN challenge_entries AS e ON e.challenge_id = c.challenge_id
LEFT JOIN workouts AS w
       ON w.member_id = e.member_id
      AND w.started_at >= c.starts_on
      AND w.started_at < c.ends_on + 1
GROUP BY c.challenge_id, c.title
ORDER BY c.challenge_id;
