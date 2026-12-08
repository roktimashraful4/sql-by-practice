-- SBP-B03-C06-Q025-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q025 · Expert · Code · Sessions from raw events
-- model answer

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
)
SELECT member_id, session_no,
       to_char(MIN(occurred_at), 'Mon DD HH24:MI') AS started,
       COUNT(*) AS events,
       string_agg(event_name, ' > ' ORDER BY occurred_at, event_id) AS path
FROM numbered
GROUP BY member_id, session_no
ORDER BY member_id, session_no;
