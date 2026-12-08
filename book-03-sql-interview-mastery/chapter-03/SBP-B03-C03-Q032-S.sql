-- SBP-B03-C03-Q032-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q032 · Hard · Predict · An inner join after a left join
-- model answer

SELECT COUNT(*) AS result_rows,
       COUNT(DISTINCT m.member_id) AS members_kept
FROM members AS m
LEFT JOIN subscriptions AS s ON s.member_id = m.member_id
JOIN charges AS c ON c.subscription_id = s.subscription_id;
