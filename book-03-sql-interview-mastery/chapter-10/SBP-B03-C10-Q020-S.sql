-- SBP-B03-C10-Q020-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q020 · Expert · Scenario · Specify the weekly report
-- model answer

WITH wk AS (
  SELECT TIMESTAMPTZ '2026-03-08 00:00+00' AS starts,
         TIMESTAMPTZ '2026-03-15 00:00+00' AS ends
)
SELECT (SELECT COUNT(DISTINCT LOWER(email)) FROM members, wk
        WHERE signed_up_at >= wk.starts AND signed_up_at < wk.ends) AS new_people,
       (SELECT COUNT(DISTINCT member_id) FROM logins, wk
        WHERE logged_in_at >= wk.starts AND logged_in_at < wk.ends) AS weekly_active,
       (SELECT COUNT(*) FROM workouts, wk
        WHERE started_at >= wk.starts AND started_at < wk.ends) AS workouts,
       (SELECT SUM(CASE status WHEN 'paid' THEN amount
                               WHEN 'refunded' THEN -amount
                               ELSE 0 END) FROM charges, wk
        WHERE charged_at >= wk.starts AND charged_at < wk.ends) AS net_cash,
       (SELECT COUNT(*) FILTER (WHERE status = 'failed') || ' of ' || COUNT(*)
        FROM charges, wk
        WHERE charged_at >= wk.starts AND charged_at < wk.ends) AS failed_charges;
