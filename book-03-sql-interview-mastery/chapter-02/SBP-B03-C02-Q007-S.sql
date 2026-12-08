-- SBP-B03-C02-Q007-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q007 · Medium · Concept · What a view is
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE TEMP VIEW current_staff AS
SELECT staff_id, full_name, team_id, salary
FROM staff
WHERE left_on IS NULL;

SELECT COUNT(*) AS current_headcount
FROM current_staff;
