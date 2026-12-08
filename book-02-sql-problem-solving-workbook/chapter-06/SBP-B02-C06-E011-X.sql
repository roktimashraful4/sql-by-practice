-- SBP-B02-C06-E011-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E011 · Medium · More than one row returned
-- verification query (not printed; produces a number quoted in the text)

SELECT l.email AS contact_email
FROM leads AS l
WHERE l.account_id = 101
ORDER BY l.created_at DESC, l.lead_id DESC
LIMIT 1;
