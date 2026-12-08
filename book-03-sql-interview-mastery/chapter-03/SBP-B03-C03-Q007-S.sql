-- SBP-B03-C03-Q007-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q007 · Easy · Predict · Joining on a key that repeats
-- model answer

SELECT COUNT(*) AS rows_returned,
       COUNT(DISTINCT m.member_id) AS distinct_members
FROM members AS m
JOIN subscriptions AS s ON s.member_id = m.member_id;
