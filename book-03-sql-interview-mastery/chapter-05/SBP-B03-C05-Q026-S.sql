-- SBP-B03-C05-Q026-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q026 · Hard · Code · Delete duplicates, keep the earliest
-- model answer

BEGIN;
DELETE FROM experiment_assignments AS a
WHERE EXISTS (SELECT 1
              FROM experiment_assignments AS b
              WHERE b.member_id = a.member_id
                AND b.experiment = a.experiment
                AND (b.assigned_at, b.assignment_id) < (a.assigned_at, a.assignment_id));
SELECT COUNT(*) AS rows_left,
       COUNT(DISTINCT member_id) AS members
FROM experiment_assignments;
ROLLBACK;
