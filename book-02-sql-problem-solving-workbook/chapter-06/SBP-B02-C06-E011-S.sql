-- SBP-B02-C06-E011-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E011 · Medium · More than one row returned
-- solution

SELECT a.name,
       (SELECT l.email
        FROM leads AS l
        WHERE l.account_id = a.account_id
        ORDER BY l.created_at DESC, l.lead_id DESC
        LIMIT 1) AS contact_email
FROM accounts AS a
ORDER BY a.name;
