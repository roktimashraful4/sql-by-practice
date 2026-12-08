-- SBP-B02-C06-E024-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E024 · Hard · Two latest activities per rep
-- solution

SELECT o.owner_id, o.name, r.activity_id, r.happened_at
FROM owners AS o
LEFT JOIN LATERAL (SELECT a.activity_id, a.happened_at
                   FROM activities AS a
                   WHERE a.owner_id = o.owner_id
                   ORDER BY a.happened_at DESC, a.activity_id DESC
                   LIMIT 2) AS r ON true
ORDER BY o.owner_id, r.happened_at DESC, r.activity_id;
