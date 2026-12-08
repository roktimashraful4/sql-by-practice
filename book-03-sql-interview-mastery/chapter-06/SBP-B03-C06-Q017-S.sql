-- SBP-B03-C06-Q017-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q017 · Hard · Code · Day-over-day revenue with quiet days
-- model answer

WITH days AS (
  SELECT d::date AS day
  FROM generate_series(DATE '2026-03-01', DATE '2026-03-10', INTERVAL '1 day') AS d
),
paid AS (
  SELECT charged_at::date AS day, SUM(amount) AS revenue
  FROM charges
  WHERE status = 'paid'
  GROUP BY 1
),
daily AS (
  SELECT days.day, COALESCE(paid.revenue, 0.00) AS revenue
  FROM days
  LEFT JOIN paid ON paid.day = days.day
)
SELECT day, revenue,
       revenue - LAG(revenue) OVER (ORDER BY day) AS change
FROM daily
ORDER BY day;
