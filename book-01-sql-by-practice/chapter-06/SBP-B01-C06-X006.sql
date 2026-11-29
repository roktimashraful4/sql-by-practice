-- SBP-B01-C06-X006
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: raw sign-ups

SELECT signup_id, raw_name, raw_email
FROM staging_signups
ORDER BY signup_id;
