-- SBP-B03-C06-Q025-T
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q025 · Expert · Code · Sessions from raw events
-- additional query in the answer

WITH flagged AS (
  SELECT member_id, event_id, event_name, occurred_at,
         CASE WHEN occurred_at - LAG(occurred_at) OVER (PARTITION BY member_id
                                                       ORDER BY occurred_at, event_id)
                   <= INTERVAL '30 minutes'
              THEN 0 ELSE 1 END AS new_session
  FROM app_events
),
numbered AS (
  SELECT *,
         SUM(new_session) OVER (PARTITION BY member_id
                                ORDER BY occurred_at, event_id) AS session_no
  FROM flagged
),
sessions AS (
  SELECT member_id, session_no,
         MIN(occurred_at) FILTER (WHERE event_name = 'view_pricing') AS first_view,
         MAX(occurred_at) FILTER (WHERE event_name = 'subscribe') AS last_subscribe
  FROM numbered
  GROUP BY member_id, session_no
)
SELECT COUNT(*) AS sessions,
       COUNT(first_view) AS with_pricing_view,
       COUNT(*) FILTER (WHERE last_subscribe > first_view) AS converted_in_session
FROM sessions;
