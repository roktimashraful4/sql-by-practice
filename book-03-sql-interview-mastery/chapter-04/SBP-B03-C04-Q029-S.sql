-- SBP-B03-C04-Q029-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q029 · Expert · Scenario · Average revenue per user: which user?
-- model answer

WITH march_cash AS (
    SELECT SUM(CASE status WHEN 'paid' THEN amount
                           WHEN 'refunded' THEN -amount
                           ELSE 0 END) AS net
    FROM charges
    WHERE charged_at >= '2026-03-01' AND charged_at < '2026-04-01'
),
users AS (
    SELECT (SELECT COUNT(*) FROM members
            WHERE signed_up_at < '2026-04-01') AS all_members,
           (SELECT COUNT(DISTINCT member_id) FROM logins
            WHERE logged_in_at >= '2026-03-01'
              AND logged_in_at < '2026-04-01') AS active_members,
           (SELECT COUNT(DISTINCT s.member_id)
            FROM charges AS c
            JOIN subscriptions AS s ON s.subscription_id = c.subscription_id
            WHERE c.status = 'paid'
              AND c.charged_at >= '2026-03-01'
              AND c.charged_at < '2026-04-01') AS paying_members
)
SELECT net,
       ROUND(net / all_members, 2) AS per_member,
       ROUND(net / active_members, 2) AS per_active_member,
       ROUND(net / paying_members, 2) AS per_paying_member
FROM march_cash, users;
