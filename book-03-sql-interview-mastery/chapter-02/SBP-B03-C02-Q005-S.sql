-- SBP-B03-C02-Q005-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q005 · Easy · Concept · DELETE, TRUNCATE and DROP
-- model answer

BEGIN;
TRUNCATE app_events;
ROLLBACK;
SELECT COUNT(*) AS events_after_rollback
FROM app_events;
