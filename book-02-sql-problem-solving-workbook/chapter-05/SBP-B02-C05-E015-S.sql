-- SBP-B02-C05-E015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E015 · Medium · Unsubscribed, then showed up
-- solution

SELECT n.email, n.unsubscribed_on, w.webinar, w.attended_on
FROM newsletter_subscribers AS n
JOIN webinar_attendees AS w ON LOWER(w.email) = n.email
WHERE w.attended_on > n.unsubscribed_on
ORDER BY n.email, w.attended_on;
