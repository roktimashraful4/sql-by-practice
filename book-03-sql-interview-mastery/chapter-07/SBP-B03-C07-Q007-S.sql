-- SBP-B03-C07-Q007-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q007 · Medium · Concept · What a NULL foreign key means
-- model answer

SELECT (SELECT COUNT(*) FROM staff WHERE team_id IS NULL) AS staff_without_team,
       (SELECT COUNT(*) FROM members WHERE referred_by IS NULL) AS members_not_referred;
