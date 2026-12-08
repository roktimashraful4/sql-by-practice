-- SBP-B03-C10-Q015-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q015 · Hard · Scenario · March churn
-- model answer

WITH covering AS (
  SELECT d.day, s.member_id
  FROM (VALUES (DATE '2026-02-28'), (DATE '2026-03-31')) AS d (day)
  JOIN subscriptions AS s
    ON s.started_on <= d.day AND (s.ended_on IS NULL OR d.day < s.ended_on)
),
start_group AS (SELECT DISTINCT member_id FROM covering WHERE day = DATE '2026-02-28'),
end_group   AS (SELECT DISTINCT member_id FROM covering WHERE day = DATE '2026-03-31')
SELECT (SELECT COUNT(*) FROM start_group) AS subscribed_at_start,
       (SELECT COUNT(*) FROM start_group
        WHERE member_id NOT IN (SELECT member_id FROM end_group)) AS churned,
       (SELECT string_agg(member_id::text, ', ' ORDER BY member_id) FROM start_group
        WHERE member_id NOT IN (SELECT member_id FROM end_group)) AS who;
