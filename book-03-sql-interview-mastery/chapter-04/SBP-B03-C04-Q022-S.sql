-- SBP-B03-C04-Q022-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q022 · Hard · Code · Share of collected cash by plan
-- model answer

SELECT s.plan,
       SUM(CASE c.status WHEN 'paid' THEN c.amount
                         WHEN 'refunded' THEN -c.amount
                         ELSE 0 END) AS net_cash,
       ROUND(100 * SUM(CASE c.status WHEN 'paid' THEN c.amount
                                     WHEN 'refunded' THEN -c.amount
                                     ELSE 0 END)
             / SUM(SUM(CASE c.status WHEN 'paid' THEN c.amount
                                     WHEN 'refunded' THEN -c.amount
                                     ELSE 0 END)) OVER (), 1) AS pct
FROM subscriptions AS s
JOIN charges AS c ON c.subscription_id = s.subscription_id
GROUP BY s.plan
ORDER BY s.plan;
