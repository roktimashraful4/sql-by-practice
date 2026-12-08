-- SBP-B02-C04-E024-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E024 · Hard · Activities and revenue per rep
-- the query as given in the problem

SELECT o.owner_id, COUNT(a.activity_id) AS activities,
       SUM(d.amount) AS deal_value
FROM owners AS o
JOIN leads AS l           ON l.owner_id = o.owner_id
LEFT JOIN activities AS a ON a.lead_id  = l.lead_id
LEFT JOIN deals AS d      ON d.lead_id  = l.lead_id
WHERE o.owner_id = 2
GROUP BY o.owner_id;
