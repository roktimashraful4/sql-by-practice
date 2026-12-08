-- SBP-B03-C10-COVER
-- SQL Interview Mastery (Book 03) · Chapter 10
-- worked example
-- additional query in the answer

SELECT 'logins' AS source, MIN(logged_in_at)::date AS first_day, MAX(logged_in_at)::date AS last_day
FROM logins
UNION ALL
SELECT 'workouts', MIN(started_at)::date, MAX(started_at)::date FROM workouts
UNION ALL
SELECT 'charges', MIN(charged_at)::date, MAX(charged_at)::date FROM charges
UNION ALL
SELECT 'app_events', MIN(occurred_at)::date, MAX(occurred_at)::date FROM app_events
UNION ALL
SELECT 'members (signups)', MIN(signed_up_at)::date, MAX(signed_up_at)::date FROM members;
