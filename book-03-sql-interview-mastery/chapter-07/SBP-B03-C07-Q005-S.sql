-- SBP-B03-C07-Q005-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q005 · Easy · Predict · Which inserts get past the CHECKs
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

INSERT INTO workouts (workout_id, member_id, started_at, activity, minutes, calories)
VALUES (9101, 301, '2026-03-15 07:00+00', 'run', 30, NULL)
RETURNING workout_id, minutes, calories;
