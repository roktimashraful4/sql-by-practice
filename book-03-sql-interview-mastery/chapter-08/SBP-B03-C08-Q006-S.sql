-- SBP-B03-C08-Q006-S
-- SQL Interview Mastery (Book 03) · Chapter 08
-- Q006 · Medium · Code · Case-insensitive email lookup
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE INDEX members_email_lower_idx ON members (LOWER(email));

SELECT member_id, email
FROM members
WHERE LOWER(email) = LOWER('Quinn.Ross@example.com')
ORDER BY member_id;
