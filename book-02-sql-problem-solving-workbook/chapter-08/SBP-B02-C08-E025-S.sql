-- SBP-B02-C08-E025-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E025 · Hard · Ranking inside the month
-- solution

SELECT month, lead_id, est_value,
       RANK() OVER (PARTITION BY month
                    ORDER BY est_value DESC) AS rank_in_month,
       ROUND(100.0 * est_value / SUM(est_value) OVER (PARTITION BY month),
             1) AS share_pct
FROM (SELECT date_trunc('month', created_at)::date AS month, lead_id, est_value
      FROM leads
      WHERE est_value IS NOT NULL) AS l
ORDER BY month, rank_in_month, lead_id;
