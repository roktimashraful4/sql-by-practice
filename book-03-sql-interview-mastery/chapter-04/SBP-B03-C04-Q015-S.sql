-- SBP-B03-C04-Q015-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q015 · Medium · Code · Average paid per paying member
-- model answer

SELECT COUNT(*) AS paying_members,
       ROUND(AVG(net), 2) AS avg_net_per_paying_member
FROM (SELECT s.member_id,
             SUM(CASE c.status WHEN 'paid' THEN c.amount
                               WHEN 'refunded' THEN -c.amount
                               ELSE 0 END) AS net
      FROM subscriptions AS s
      JOIN charges AS c ON c.subscription_id = s.subscription_id
      GROUP BY s.member_id) AS per_member
WHERE net > 0;
