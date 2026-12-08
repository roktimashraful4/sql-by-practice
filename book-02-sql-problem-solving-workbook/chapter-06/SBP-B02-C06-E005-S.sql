-- SBP-B02-C06-E005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E005 · Easy · On both lists
-- solution

SELECT email FROM newsletter_subscribers
INTERSECT
SELECT LOWER(email) FROM webinar_attendees
ORDER BY email;
