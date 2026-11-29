-- SBP-B01-C06-X007
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: names and emails, cleaned

SELECT signup_id,
       INITCAP(TRIM(raw_name)) AS name,
       LOWER(TRIM(raw_email))  AS email
FROM staging_signups
ORDER BY signup_id;
