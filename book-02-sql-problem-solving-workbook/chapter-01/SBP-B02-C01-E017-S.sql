-- SBP-B02-C01-E017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E017 · Easy · West team veterans
-- solution

SELECT owner_id, name, hired_on
FROM owners
WHERE team = 'West'
  AND hired_on < DATE '2024-01-01'
ORDER BY hired_on;
