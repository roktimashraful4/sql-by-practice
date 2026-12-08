-- SBP-B03-C04-Q030-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q030 · Expert · Code · A pricing funnel in one pass
-- model answer

WITH firsts AS (
    SELECT member_id,
           MIN(occurred_at) FILTER (WHERE event_name = 'view_pricing') AS viewed,
           MIN(occurred_at) FILTER (WHERE event_name = 'start_trial') AS trialed,
           MIN(occurred_at) FILTER (WHERE event_name = 'subscribe') AS subscribed
    FROM app_events
    GROUP BY member_id
)
SELECT COUNT(viewed) AS viewed,
       COUNT(*) FILTER (WHERE trialed > viewed) AS trial_after_view,
       COUNT(*) FILTER (WHERE subscribed > viewed) AS subscribed_after_view,
       ROUND(COUNT(*) FILTER (WHERE subscribed > viewed)::numeric
             / NULLIF(COUNT(viewed), 0), 3) AS view_to_subscribe
FROM firsts;
