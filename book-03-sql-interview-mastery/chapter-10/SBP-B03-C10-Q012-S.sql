-- SBP-B03-C10-Q012-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q012 · Medium · Code · Revenue by country
-- model answer

SELECT m.country,
       COUNT(DISTINCT m.member_id) AS paying_members,
       SUM(CASE c.status WHEN 'paid' THEN c.amount
                         WHEN 'refunded' THEN -c.amount
                         ELSE 0 END) AS net_cash
FROM charges AS c
JOIN subscriptions AS s ON s.subscription_id = c.subscription_id
JOIN members AS m ON m.member_id = s.member_id
GROUP BY m.country
ORDER BY net_cash DESC, m.country;
