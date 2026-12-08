-- SBP-B03-C02-Q023-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q023 · Easy · Predict · An alias in WHERE
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

SELECT workout_id, minutes / 60.0 AS hours
FROM workouts
WHERE hours > 1;
