-- SBP-B03-C03-Q029-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q029 · Hard · Debug · An OR inside ON
-- model answer

SELECT COUNT(*) AS rows_returned
FROM members AS m
LEFT JOIN subscriptions AS s
       ON s.member_id = m.member_id OR s.plan = 'annual';
