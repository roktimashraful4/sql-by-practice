-- SBP-B01-C06-E001
-- SQL by Practice, Book 01 · Chapter 06
-- exercise solution: Amounts as numbers

SELECT signup_id,
       CAST(raw_amount AS numeric(12,2)) AS amount
FROM staging_signups
ORDER BY signup_id;
