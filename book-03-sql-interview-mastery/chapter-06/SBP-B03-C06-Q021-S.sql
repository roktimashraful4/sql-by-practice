-- SBP-B03-C06-Q021-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q021 · Hard · Code · Overlapping subscriptions
-- model answer

WITH ordered AS (
  SELECT member_id, subscription_id, started_on, ended_on,
         LAG(subscription_id) OVER w AS prev_id,
         LAG(COALESCE(ended_on, 'infinity')) OVER w AS prev_ends
  FROM subscriptions
  WINDOW w AS (PARTITION BY member_id ORDER BY started_on, subscription_id)
)
SELECT member_id, prev_id, subscription_id, started_on, prev_ends AS prev_ended_on
FROM ordered
WHERE started_on < prev_ends
ORDER BY member_id, started_on;
