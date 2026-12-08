-- SBP-B01-C06-E004
-- SQL by Practice, Book 01 · Chapter 06
-- exercise solution: Trimmed names

SELECT signup_id,
       TRIM(raw_name)         AS name,
       LENGTH(raw_name)       AS raw_length,
       LENGTH(TRIM(raw_name)) AS trimmed_length
FROM staging_signups
ORDER BY signup_id;
