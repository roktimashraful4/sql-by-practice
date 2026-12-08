-- SBP-B03-C11-Q011-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q011 · Hard · Debug · The average price dropped after a join
-- model answer

SELECT (SELECT COUNT(*) FROM subscriptions) AS subscriptions,
       (SELECT COUNT(*) FROM subscriptions AS s
        JOIN charges AS c ON c.subscription_id = s.subscription_id) AS rows_after_join,
       (SELECT ROUND(AVG(price), 2) FROM subscriptions) AS avg_per_subscription,
       (SELECT ROUND(AVG(s.price), 2) FROM subscriptions AS s
        JOIN charges AS c ON c.subscription_id = s.subscription_id) AS avg_after_join;
