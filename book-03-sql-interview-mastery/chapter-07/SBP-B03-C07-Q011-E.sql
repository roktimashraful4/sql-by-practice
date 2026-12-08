-- SBP-B03-C07-Q011-E
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q011 · Medium · Debug · A unique email index that won't build
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE UNIQUE INDEX members_email_lower_key ON members (LOWER(email));
