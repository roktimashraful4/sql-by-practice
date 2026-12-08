-- SBP-B03-C07-Q009-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q009 · Medium · Predict · Deleting a member
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

DELETE FROM members WHERE member_id = 324
RETURNING member_id, display_name;
