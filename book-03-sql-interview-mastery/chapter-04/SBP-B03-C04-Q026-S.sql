-- SBP-B03-C04-Q026-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q026 · Hard · Code · Time from signup to first workout
-- model answer

SELECT m.member_id,
       MIN(w.started_at) - m.signed_up_at AS time_to_first_workout
FROM members AS m
JOIN workouts AS w ON w.member_id = m.member_id
WHERE m.signed_up_at >= '2026-03-01'
GROUP BY m.member_id, m.signed_up_at
ORDER BY m.member_id;
