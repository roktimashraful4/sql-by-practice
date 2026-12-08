-- SBP-B02-C06-E014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E014 · Medium · One timeline from two lists
-- solution

SELECT subscribed_on AS touched_on, email, 'newsletter' AS touchpoint
FROM newsletter_subscribers
UNION ALL
SELECT attended_on, LOWER(email), webinar
FROM webinar_attendees
ORDER BY touched_on DESC, email, touchpoint;
