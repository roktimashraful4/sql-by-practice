-- SBP-B02-C06-E011-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E011 · Medium · More than one row returned
-- the query as given in the problem
-- This statement is expected to FAIL; the book prints the error it raises.

SELECT a.name,
       (SELECT l.email FROM leads AS l
        WHERE l.account_id = a.account_id) AS contact_email
FROM accounts AS a;
