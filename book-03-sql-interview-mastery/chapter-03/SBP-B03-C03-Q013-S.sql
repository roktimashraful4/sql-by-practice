-- SBP-B03-C03-Q013-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q013 · Medium · Predict · FULL JOIN of two challenges
-- model answer

SELECT a.member_id AS march_miles, b.member_id AS yoga_week
FROM (SELECT member_id FROM challenge_entries WHERE challenge_id = 41) AS a
FULL JOIN (SELECT member_id FROM challenge_entries WHERE challenge_id = 42) AS b
       ON b.member_id = a.member_id
ORDER BY COALESCE(a.member_id, b.member_id);
