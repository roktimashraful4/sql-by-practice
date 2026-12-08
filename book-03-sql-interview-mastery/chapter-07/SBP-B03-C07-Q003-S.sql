-- SBP-B03-C07-Q003-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q003 · Easy · Design · Members and challenges
-- model answer

SELECT member_id, COUNT(*) AS challenges_joined
FROM challenge_entries
GROUP BY member_id
HAVING COUNT(*) > 1
ORDER BY member_id;
