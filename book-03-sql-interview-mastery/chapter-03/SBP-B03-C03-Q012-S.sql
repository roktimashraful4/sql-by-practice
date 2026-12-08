-- SBP-B03-C03-Q012-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q012 · Medium · Predict · COUNT(*) after a LEFT JOIN
-- model answer

SELECT c.title,
       COUNT(*) AS count_star,
       COUNT(e.member_id) AS entrants
FROM challenges AS c
LEFT JOIN challenge_entries AS e ON e.challenge_id = c.challenge_id
GROUP BY c.challenge_id, c.title
ORDER BY c.challenge_id;
