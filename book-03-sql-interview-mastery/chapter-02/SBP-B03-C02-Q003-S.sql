-- SBP-B03-C02-Q003-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q003 · Easy · Concept · What a foreign key promises
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

INSERT INTO logins (login_id, member_id, logged_in_at)
VALUES (9999, 999, '2026-03-20 08:00+00');
