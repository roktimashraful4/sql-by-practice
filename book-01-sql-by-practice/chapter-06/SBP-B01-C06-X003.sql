-- SBP-B01-C06-X003
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: the same amounts, cast to numbers and sorted

SELECT signup_id,
       CAST(raw_amount AS numeric(12,2)) AS amount
FROM staging_signups
ORDER BY amount, signup_id;
