-- SBP-B03-C10-Q019-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q019 · Expert · Code · Revenue by signup cohort
-- model answer

WITH cohort_size AS (
  SELECT date_trunc('month', signed_up_at)::date AS cohort, COUNT(*) AS members
  FROM members
  GROUP BY 1
),
cash AS (
  SELECT date_trunc('month', m.signed_up_at)::date AS cohort,
         SUM(CASE c.status WHEN 'paid' THEN c.amount
                           WHEN 'refunded' THEN -c.amount
                           ELSE 0 END) FILTER (WHERE c.charged_at < '2026-02-01') AS jan,
         SUM(CASE c.status WHEN 'paid' THEN c.amount
                           WHEN 'refunded' THEN -c.amount
                           ELSE 0 END) FILTER (WHERE c.charged_at >= '2026-02-01'
                                                 AND c.charged_at < '2026-03-01') AS feb,
         SUM(CASE c.status WHEN 'paid' THEN c.amount
                           WHEN 'refunded' THEN -c.amount
                           ELSE 0 END) FILTER (WHERE c.charged_at >= '2026-03-01') AS mar
  FROM charges AS c
  JOIN subscriptions AS s ON s.subscription_id = c.subscription_id
  JOIN members AS m ON m.member_id = s.member_id
  GROUP BY 1
)
SELECT z.cohort, z.members, c.jan, c.feb, c.mar,
       COALESCE(c.jan, 0) + COALESCE(c.feb, 0) + COALESCE(c.mar, 0) AS total,
       ROUND((COALESCE(c.jan, 0) + COALESCE(c.feb, 0) + COALESCE(c.mar, 0)) / z.members, 2)
         AS per_member
FROM cohort_size AS z
LEFT JOIN cash AS c ON c.cohort = z.cohort
ORDER BY z.cohort;
