-- SBP-B02-C03-E028-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E028 · Hard · Weighted pipeline value
-- solution

SELECT owner_id,
       COUNT(*) AS open_leads,
       COUNT(*) - COUNT(est_value) AS unvalued,
       ROUND(COALESCE(SUM(est_value * CASE status
                                        WHEN 'new'       THEN 0.10
                                        WHEN 'working'   THEN 0.25
                                        WHEN 'qualified' THEN 0.50
                                      END), 0), 0) AS weighted_value
FROM leads
WHERE status IN ('new', 'working', 'qualified')
  AND owner_id IS NOT NULL
GROUP BY owner_id
ORDER BY weighted_value DESC, owner_id;
