-- SBP-B02-C01-E003-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E003 · Easy · Accounts outside the United States
-- solution

SELECT name, country
FROM accounts
WHERE country <> 'US'
ORDER BY country, name;
