-- SBP-B03-C07-Q006-E
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q006 · Easy · Predict · Joining the same challenge twice
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

INSERT INTO challenge_entries (challenge_id, member_id, joined_at, finished)
VALUES (41, 301, '2026-03-12 08:00+00', false);
