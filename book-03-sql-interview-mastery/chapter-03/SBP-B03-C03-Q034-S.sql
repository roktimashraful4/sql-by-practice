-- SBP-B03-C03-Q034-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q034 · Expert · Code · Members in every March challenge
-- model answer

WITH march AS (
    SELECT challenge_id
    FROM challenges
    WHERE starts_on >= DATE '2026-03-01'
      AND starts_on < DATE '2026-04-01'
)
SELECT e.member_id
FROM challenge_entries AS e
JOIN march AS ma ON ma.challenge_id = e.challenge_id
GROUP BY e.member_id
HAVING COUNT(DISTINCT e.challenge_id) = (SELECT COUNT(*) FROM march)
ORDER BY e.member_id;
