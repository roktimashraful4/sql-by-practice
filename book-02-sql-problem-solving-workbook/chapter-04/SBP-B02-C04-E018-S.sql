-- SBP-B02-C04-E018-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E018 · Medium · Help from outside
-- solution

SELECT a.activity_id, a.lead_id,
       who.name AS logged_by,
       lo.name  AS lead_owner,
       a.kind
FROM activities AS a
JOIN leads  AS l   ON l.lead_id   = a.lead_id
JOIN owners AS who ON who.owner_id = a.owner_id
JOIN owners AS lo  ON lo.owner_id  = l.owner_id
WHERE a.owner_id <> l.owner_id
ORDER BY a.activity_id;
