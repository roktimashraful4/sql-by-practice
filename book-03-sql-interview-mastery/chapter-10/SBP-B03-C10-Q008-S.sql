-- SBP-B03-C10-Q008-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q008 · Hard · Code · Trial to paid within a week
-- model answer

WITH trials AS (
  SELECT member_id, MIN(occurred_at) AS trial_at
  FROM app_events
  WHERE event_name = 'start_trial'
  GROUP BY member_id
),
data_end AS (
  SELECT MAX(occurred_at) AS last_event FROM app_events
)
SELECT COUNT(*) AS trials,
       COUNT(*) FILTER (WHERE t.trial_at + INTERVAL '7 days' <= d.last_event) AS fully_observed,
       COUNT(*) FILTER (WHERE t.trial_at + INTERVAL '7 days' <= d.last_event
                          AND EXISTS (SELECT 1 FROM app_events AS e
                                      WHERE e.member_id = t.member_id
                                        AND e.event_name = 'subscribe'
                                        AND e.occurred_at > t.trial_at
                                        AND e.occurred_at <= t.trial_at + INTERVAL '7 days'))
         AS converted_in_7d
FROM trials AS t
CROSS JOIN data_end AS d;
