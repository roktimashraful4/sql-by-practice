-- SBP-B02-C02-E014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E014 · Easy · Teams, newest rep first
-- solution

SELECT team, name, hired_on
FROM owners
ORDER BY team, hired_on DESC, owner_id;
