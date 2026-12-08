-- SBP-B03-C06-Q024-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q024 · Expert · Code · Merge subscriptions into coverage periods
-- model answer

WITH subs AS (
  SELECT member_id, started_on, COALESCE(ended_on, 'infinity') AS ends
  FROM subscriptions
),
flagged AS (
  SELECT *,
         CASE WHEN started_on <= MAX(ends) OVER (PARTITION BY member_id
                                                ORDER BY started_on, ends
                                                ROWS BETWEEN UNBOUNDED PRECEDING
                                                         AND 1 PRECEDING)
              THEN 0 ELSE 1 END AS new_period
  FROM subs
),
numbered AS (
  SELECT *,
         SUM(new_period) OVER (PARTITION BY member_id
                               ORDER BY started_on, ends
                               ROWS UNBOUNDED PRECEDING) AS period
  FROM flagged
)
SELECT member_id, period,
       MIN(started_on) AS covered_from,
       NULLIF(MAX(ends), 'infinity') AS covered_until,
       COUNT(*) AS subscriptions
FROM numbered
GROUP BY member_id, period
ORDER BY member_id, period;
