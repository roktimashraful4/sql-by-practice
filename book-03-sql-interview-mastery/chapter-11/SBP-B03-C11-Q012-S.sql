-- SBP-B03-C11-Q012-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q012 · Hard · Debug · The Lagos team's signup count
-- model answer

SELECT member_id,
       signed_up_at::date AS utc_day,
       (signed_up_at AT TIME ZONE 'Africa/Lagos')::date AS lagos_day
FROM members
WHERE signed_up_at >= '2026-01-30' AND signed_up_at < '2026-02-03'
ORDER BY signed_up_at;
