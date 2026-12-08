-- SBP-B02-C06-E020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E020 · Hard · Every lead met in person
-- solution

SELECT o.owner_id, o.name
FROM owners AS o
WHERE EXISTS (SELECT 1 FROM leads AS l WHERE l.owner_id = o.owner_id)
  AND NOT EXISTS (
        SELECT 1
        FROM leads AS l
        WHERE l.owner_id = o.owner_id
          AND NOT EXISTS (SELECT 1 FROM activities AS a
                          WHERE a.lead_id = l.lead_id
                            AND a.kind = 'meeting'))
ORDER BY o.owner_id;
