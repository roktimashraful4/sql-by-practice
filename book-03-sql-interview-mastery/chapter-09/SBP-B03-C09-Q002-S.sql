-- SBP-B03-C09-Q002-S
-- SQL Interview Mastery (Book 03) · Chapter 09
-- Q002 · Easy · Code · Undo with ROLLBACK
-- model answer

BEGIN;
DELETE FROM charges WHERE status = 'failed';
ROLLBACK;
SELECT COUNT(*) AS failed_after_rollback FROM charges WHERE status = 'failed';
