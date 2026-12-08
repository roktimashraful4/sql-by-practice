-- SBP-B02-C03-E026-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E026 · Hard · Each rep's usual move
-- solution

SELECT owner_id,
       mode() WITHIN GROUP (ORDER BY kind) AS usual_kind,
       COUNT(*) AS activities
FROM activities
GROUP BY owner_id
ORDER BY owner_id;
