-- SBP-B02-C01-E012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E012 · Easy · Personal email addresses
-- solution

SELECT lead_id, email
FROM leads
WHERE email LIKE '%@mail.example'
ORDER BY lead_id;
