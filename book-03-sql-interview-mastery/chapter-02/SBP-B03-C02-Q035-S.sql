-- SBP-B03-C02-Q035-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q035 · Easy · Predict · BETWEEN on timestamps
-- model answer

SELECT COUNT(*) FILTER (WHERE signed_up_at BETWEEN '2026-03-01' AND '2026-03-31')
         AS between_count,
       COUNT(*) FILTER (WHERE signed_up_at >= '2026-03-01'
                          AND signed_up_at < '2026-04-01')
         AS half_open_count
FROM members;
