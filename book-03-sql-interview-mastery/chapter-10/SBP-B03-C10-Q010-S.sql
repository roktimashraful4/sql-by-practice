-- SBP-B03-C10-Q010-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q010 · Hard · Scenario · Reading the pricing experiment
-- model answer

WITH clean AS (
  SELECT member_id, MIN(variant) AS variant, MIN(assigned_at) AS assigned_at
  FROM experiment_assignments
  WHERE experiment = 'pricing_v2'
  GROUP BY member_id
  HAVING COUNT(DISTINCT variant) = 1
)
SELECT c.variant,
       COUNT(*) AS members,
       COUNT(*) FILTER (WHERE EXISTS (SELECT 1 FROM app_events AS e
                                      WHERE e.member_id = c.member_id
                                        AND e.event_name = 'subscribe'
                                        AND e.occurred_at > c.assigned_at)) AS converted
FROM clean AS c
GROUP BY c.variant
ORDER BY c.variant;
