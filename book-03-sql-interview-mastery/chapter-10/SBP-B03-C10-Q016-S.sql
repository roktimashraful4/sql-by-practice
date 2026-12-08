-- SBP-B03-C10-Q016-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q016 · Medium · Code · Members who came back
-- model answer

WITH ordered AS (
  SELECT member_id, subscription_id, started_on,
         LAG(ended_on) OVER (PARTITION BY member_id ORDER BY started_on) AS previous_end
  FROM subscriptions
)
SELECT member_id, subscription_id, previous_end, started_on,
       started_on - previous_end AS days_away
FROM ordered
WHERE started_on > previous_end
ORDER BY member_id;
