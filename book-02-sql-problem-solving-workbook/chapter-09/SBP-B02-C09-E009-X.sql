-- SBP-B02-C09-E009-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E009 · Medium · How fast does a lead get a first touch?
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS untouched
FROM leads AS l
WHERE NOT EXISTS (SELECT 1 FROM activities AS a WHERE a.lead_id = l.lead_id);
