-- SBP-B03-C03-Q030-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q030 · Hard · Code · Sales reps with leads but no deals
-- model answer

SELECT o.owner_id, o.name
FROM owners AS o
WHERE EXISTS (SELECT 1 FROM leads AS l WHERE l.owner_id = o.owner_id)
  AND NOT EXISTS (SELECT 1
                  FROM leads AS l
                  JOIN deals AS d ON d.lead_id = l.lead_id
                  WHERE l.owner_id = o.owner_id)
ORDER BY o.owner_id;
