-- SBP-B01-C06-X002
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: sorting numbers stored as text

SELECT signup_id, raw_amount
FROM staging_signups
ORDER BY raw_amount, signup_id;
