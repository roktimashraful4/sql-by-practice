-- SBP-B02-C04-E024-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E024 · Hard · Activities and revenue per rep
-- solution

SELECT o.owner_id, o.name,
       COALESCE(a.activities, 0) AS activities,
       COALESCE(v.deal_value, 0) AS deal_value
FROM owners AS o
LEFT JOIN (SELECT owner_id, COUNT(*) AS activities
           FROM activities
           GROUP BY owner_id) AS a ON a.owner_id = o.owner_id
LEFT JOIN (SELECT l.owner_id, SUM(d.amount) AS deal_value
           FROM deals AS d
           JOIN leads AS l ON l.lead_id = d.lead_id
           GROUP BY l.owner_id) AS v ON v.owner_id = o.owner_id
ORDER BY o.owner_id;
