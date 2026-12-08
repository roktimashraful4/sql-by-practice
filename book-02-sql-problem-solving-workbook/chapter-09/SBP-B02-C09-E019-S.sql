-- SBP-B02-C09-E019-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E019 · Hard · Q3 against Q4, rep by rep
-- solution

SELECT o.owner_id, o.name,
       COUNT(a.activity_id) FILTER (WHERE a.happened_at >= DATE '2025-07-01'
                                      AND a.happened_at <  DATE '2025-10-01')
           AS q3,
       COUNT(a.activity_id) FILTER (WHERE a.happened_at >= DATE '2025-10-01'
                                      AND a.happened_at <  DATE '2026-01-01')
           AS q4,
       COUNT(a.activity_id) FILTER (WHERE a.happened_at >= DATE '2025-10-01'
                                      AND a.happened_at <  DATE '2026-01-01')
     - COUNT(a.activity_id) FILTER (WHERE a.happened_at >= DATE '2025-07-01'
                                      AND a.happened_at <  DATE '2025-10-01')
           AS change
FROM owners AS o
LEFT JOIN activities AS a ON a.owner_id = o.owner_id
GROUP BY o.owner_id, o.name
ORDER BY change DESC, o.owner_id;
