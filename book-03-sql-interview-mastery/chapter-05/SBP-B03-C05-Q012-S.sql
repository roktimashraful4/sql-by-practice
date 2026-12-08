-- SBP-B03-C05-Q012-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q012 · Medium · Code · Entered both challenges
-- model answer

SELECT member_id FROM challenge_entries WHERE challenge_id = 41
INTERSECT
SELECT member_id FROM challenge_entries WHERE challenge_id = 42
ORDER BY member_id;
