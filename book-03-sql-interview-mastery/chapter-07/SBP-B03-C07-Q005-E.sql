-- SBP-B03-C07-Q005-E
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q005 · Easy · Predict · Which inserts get past the CHECKs
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

INSERT INTO workouts (workout_id, member_id, started_at, activity, minutes, calories)
VALUES (9100, 301, '2026-03-15 07:00+00', 'run', 0, 250);
