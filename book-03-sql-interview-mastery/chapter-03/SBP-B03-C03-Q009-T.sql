-- SBP-B03-C03-Q009-T
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q009 · Medium · Predict · A WHERE that undoes the LEFT JOIN
-- additional query in the answer

SELECT COUNT(*) AS rows_with_on
FROM members AS m
LEFT JOIN subscriptions AS s
       ON s.member_id = m.member_id
      AND s.plan = 'annual';
