-- SBP-B03-C03-Q034-T
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q034 · Expert · Code · Members in every March challenge
-- additional query in the answer

SELECT m.member_id
FROM members AS m
WHERE NOT EXISTS (
        SELECT 1
        FROM challenges AS c
        WHERE c.starts_on >= DATE '2026-03-01'
          AND c.starts_on < DATE '2026-04-01'
          AND NOT EXISTS (SELECT 1
                          FROM challenge_entries AS e
                          WHERE e.challenge_id = c.challenge_id
                            AND e.member_id = m.member_id))
ORDER BY m.member_id;
