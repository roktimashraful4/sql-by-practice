-- SBP-B03-C10-Q006-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q006 · Hard · Scenario · Did the challenge make people less active
-- model answer

SELECT e.member_id,
       e.joined_at::date AS joined,
       COUNT(w.workout_id) FILTER (WHERE w.started_at >= e.joined_at - INTERVAL '7 days'
                                     AND w.started_at <  e.joined_at) AS before_7d,
       COUNT(w.workout_id) FILTER (WHERE w.started_at >= e.joined_at
                                     AND w.started_at <  e.joined_at + INTERVAL '7 days') AS after_7d,
       DATE '2026-03-15' - e.joined_at::date AS days_observed_after
FROM challenge_entries AS e
LEFT JOIN workouts AS w ON w.member_id = e.member_id
WHERE e.challenge_id = 43
GROUP BY e.member_id, e.joined_at
ORDER BY e.member_id;
