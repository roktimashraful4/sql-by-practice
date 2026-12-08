-- SBP-B03-C04-Q024-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q024 · Hard · Code · Failed-charge rate by month
-- model answer

SELECT date_trunc('month', charged_at)::date AS month,
       COUNT(*) FILTER (WHERE status = 'failed') AS failed,
       COUNT(*) FILTER (WHERE status IN ('paid', 'failed')) AS attempts,
       ROUND(100.0 * COUNT(*) FILTER (WHERE status = 'failed')
             / NULLIF(COUNT(*) FILTER (WHERE status IN ('paid', 'failed')), 0), 1)
         AS failed_pct
FROM charges
GROUP BY 1
ORDER BY 1;
