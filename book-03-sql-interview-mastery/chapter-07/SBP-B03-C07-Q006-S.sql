-- SBP-B03-C07-Q006-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q006 · Easy · Predict · Joining the same challenge twice
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

INSERT INTO challenge_entries (challenge_id, member_id, joined_at, finished)
VALUES (41, 301, '2026-03-12 08:00+00', false)
ON CONFLICT (challenge_id, member_id) DO NOTHING;

SELECT COUNT(*) AS ava_entries_in_41
FROM challenge_entries
WHERE challenge_id = 41 AND member_id = 301;
