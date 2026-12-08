-- SBP-B03-C09-Q002-A
-- SQL Interview Mastery (Book 03) · Chapter 09
-- Q002 · Easy · Code · Undo with ROLLBACK
-- setup step of the answer

BEGIN;
DELETE FROM charges WHERE status = 'failed';
SELECT COUNT(*) AS failed_left_inside FROM charges WHERE status = 'failed';
