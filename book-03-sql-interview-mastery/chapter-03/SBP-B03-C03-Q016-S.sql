-- SBP-B03-C03-Q016-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q016 · Medium · Predict · A price summed after a join
-- model answer

SELECT COUNT(*) AS joined_rows,
       SUM(s.price) AS summed_price
FROM subscriptions AS s
JOIN charges AS c ON c.subscription_id = s.subscription_id
WHERE s.member_id = 301;
