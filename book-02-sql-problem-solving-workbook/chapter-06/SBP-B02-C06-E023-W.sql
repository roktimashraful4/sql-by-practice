-- SBP-B02-C06-E023-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E023 · Hard · Where the parentheses go
-- the query as given in the problem

SELECT email FROM newsletter_subscribers
UNION
SELECT LOWER(email) FROM webinar_attendees
INTERSECT
SELECT LOWER(email) FROM leads
ORDER BY email;
