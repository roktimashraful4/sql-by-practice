-- SBP-B03-C02-Q037-T
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q037 · Medium · Predict · A timestamp compared to a date
-- additional query in the answer

SELECT member_id, signed_up_at
FROM members
WHERE signed_up_at >= '2026-03-01'
  AND signed_up_at < '2026-03-02';
