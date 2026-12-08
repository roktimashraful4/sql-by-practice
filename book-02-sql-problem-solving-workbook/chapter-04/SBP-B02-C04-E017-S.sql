-- SBP-B02-C04-E017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E017 · Medium · Webinar attendees who are leads
-- solution

SELECT l.lead_id, l.full_name, w.webinar, w.attended_on
FROM leads AS l
JOIN webinar_attendees AS w ON LOWER(w.email) = LOWER(l.email)
ORDER BY l.lead_id, w.attended_on;
