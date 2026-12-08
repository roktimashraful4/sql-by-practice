-- SBP-B03-C10-Q018-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q018 · Expert · Scenario · How many members do we have
-- model answer

SELECT (SELECT COUNT(*) FROM members) AS accounts,
       (SELECT COUNT(DISTINCT LOWER(email)) FROM members) AS people,
       (SELECT COUNT(DISTINCT member_id) FROM logins) AS ever_logged_in,
       (SELECT COUNT(DISTINCT member_id) FROM logins
        WHERE logged_in_at >= '2026-03-08' AND logged_in_at < '2026-03-15') AS active_last_week,
       (SELECT COUNT(DISTINCT member_id) FROM subscriptions
        WHERE started_on <= DATE '2026-03-31'
          AND (ended_on IS NULL OR ended_on > DATE '2026-03-31')) AS subscribed_mar_31;
