-- SBP-B03-C03-Q009-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q009 · Medium · Predict · A WHERE that undoes the LEFT JOIN
-- model answer

SELECT COUNT(*) AS rows_with_where
FROM members AS m
LEFT JOIN subscriptions AS s ON s.member_id = m.member_id
WHERE s.plan = 'annual';
