-- SBP-B03-C10-Q017-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q017 · Expert · Scenario · Explain the change in MRR
-- model answer

WITH snap AS (
  SELECT d.day, s.member_id,
         SUM(CASE s.plan WHEN 'annual' THEN s.price / 12 ELSE s.price END) AS mrr
  FROM (VALUES (DATE '2026-02-28'), (DATE '2026-03-31')) AS d (day)
  JOIN subscriptions AS s
    ON s.started_on <= d.day AND (s.ended_on IS NULL OR d.day < s.ended_on)
  GROUP BY d.day, s.member_id
),
compared AS (
  SELECT COALESCE(a.member_id, b.member_id) AS member_id,
         COALESCE(a.mrr, 0) AS mrr_start,
         COALESCE(b.mrr, 0) AS mrr_end
  FROM (SELECT * FROM snap WHERE day = DATE '2026-02-28') AS a
  FULL JOIN (SELECT * FROM snap WHERE day = DATE '2026-03-31') AS b
    ON b.member_id = a.member_id
),
classified AS (
  SELECT member_id, mrr_end - mrr_start AS change,
         CASE WHEN mrr_start = 0 AND EXISTS (SELECT 1 FROM subscriptions AS s
                                             WHERE s.member_id = compared.member_id
                                               AND s.started_on < DATE '2026-03-01')
                   THEN 'reactivated'
              WHEN mrr_start = 0 THEN 'new'
              WHEN mrr_end = 0 THEN 'churned'
              WHEN mrr_end > mrr_start THEN 'expansion'
              WHEN mrr_end < mrr_start THEN 'contraction'
              ELSE 'unchanged' END AS movement
  FROM compared
)
SELECT movement, COUNT(*) AS members, ROUND(SUM(change), 2) AS mrr_change
FROM classified
GROUP BY movement
ORDER BY mrr_change DESC, movement;
