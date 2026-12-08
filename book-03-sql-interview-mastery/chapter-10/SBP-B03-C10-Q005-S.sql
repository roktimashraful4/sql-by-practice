-- SBP-B03-C10-Q005-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q005 · Medium · Code · Challenge completion rates
-- model answer

SELECT c.title,
       COUNT(e.member_id) AS entrants,
       COUNT(*) FILTER (WHERE e.finished) AS finished,
       COUNT(e.member_id) FILTER (WHERE e.finished IS NULL) AS unknown,
       ROUND(100.0 * COUNT(*) FILTER (WHERE e.finished)
             / NULLIF(COUNT(e.finished), 0), 1) AS pct_of_known
FROM challenges AS c
LEFT JOIN challenge_entries AS e ON e.challenge_id = c.challenge_id
GROUP BY c.challenge_id, c.title
ORDER BY c.challenge_id;
