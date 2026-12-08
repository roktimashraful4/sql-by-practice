-- SBP-B02-C06-E006-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E006 · Easy · Readers who never showed up
-- solution

SELECT email FROM newsletter_subscribers
EXCEPT
SELECT LOWER(email) FROM webinar_attendees
ORDER BY email;
