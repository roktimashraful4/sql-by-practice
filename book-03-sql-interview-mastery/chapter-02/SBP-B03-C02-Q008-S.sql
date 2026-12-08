-- SBP-B03-C02-Q008-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q008 · Medium · Concept · What each constraint prevents
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

INSERT INTO workouts (workout_id, member_id, started_at, activity, minutes)
VALUES (9999, 301, '2026-03-20 07:00+00', 'hike', 40);
