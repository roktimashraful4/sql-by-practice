-- SBP-B03-C06-Q017-X
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q017 · Hard · Code · Day-over-day revenue with quiet days
-- the wrong answer the text discusses

SELECT charged_at::date AS day, SUM(amount) AS revenue,
       SUM(amount) - LAG(SUM(amount)) OVER (ORDER BY charged_at::date) AS change
FROM charges
WHERE status = 'paid'
  AND charged_at >= '2026-03-01' AND charged_at < '2026-03-11'
GROUP BY charged_at::date
ORDER BY day;
