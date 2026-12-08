-- SBP-B01-C06-E003
-- SQL by Practice, Book 01 · Chapter 06
-- exercise solution: Lowercase emails

SELECT signup_id,
       LOWER(raw_email) AS email
FROM staging_signups
ORDER BY signup_id;
