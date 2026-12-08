-- SBP-B02-C02-E020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E020 · Medium · Pin the director to the top
-- solution

SELECT owner_id, name, team
FROM owners
ORDER BY (owner_id <> 1), name, owner_id;
