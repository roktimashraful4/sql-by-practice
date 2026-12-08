-- SBP-B02-C09-E006-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E006 · Medium · Quarter by source
-- solution

SELECT source,
       COUNT(*) FILTER (WHERE created_at >= DATE '2025-07-01'
                          AND created_at <  DATE '2025-10-01') AS q3,
       COUNT(*) FILTER (WHERE created_at >= DATE '2025-10-01'
                          AND created_at <  DATE '2026-01-01') AS q4,
       COUNT(*) AS total
FROM leads
GROUP BY source
ORDER BY total DESC, source;
