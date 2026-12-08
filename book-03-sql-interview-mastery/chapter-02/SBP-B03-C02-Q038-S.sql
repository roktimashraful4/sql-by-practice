-- SBP-B03-C02-Q038-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q038 · Medium · Code · Signup date in the member's time zone
-- model answer

SELECT signed_up_at,
       signed_up_at AT TIME ZONE 'UTC' AS utc_time,
       signed_up_at AT TIME ZONE 'Africa/Lagos' AS lagos_time
FROM members
WHERE member_id = 306;
