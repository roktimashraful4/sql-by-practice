-- SBP-B03-C07-Q009-E
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q009 · Medium · Predict · Deleting a member
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

DELETE FROM members WHERE member_id = 309;
