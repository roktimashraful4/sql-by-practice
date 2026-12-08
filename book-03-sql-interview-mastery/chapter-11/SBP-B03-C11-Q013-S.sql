-- SBP-B03-C11-Q013-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q013 · Hard · Debug · Average daily revenue looks great
-- model answer

SELECT COUNT(*) AS days_with_sales,
       SUM(revenue) AS total,
       ROUND(AVG(revenue), 2) AS avg_over_sales_days,
       ROUND(SUM(revenue) / 21.0, 2) AS avg_per_calendar_day
FROM (SELECT charged_at::date AS day, SUM(amount) AS revenue
      FROM charges
      WHERE status = 'paid'
        AND charged_at >= '2026-03-01' AND charged_at < '2026-03-22'
      GROUP BY 1) AS daily;
