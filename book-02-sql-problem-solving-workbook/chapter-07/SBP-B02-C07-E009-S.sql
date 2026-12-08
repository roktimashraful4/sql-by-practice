-- SBP-B02-C07-E009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E009 · Medium · Whose leads came to the webinars?
-- solution

WITH attendees AS (
    SELECT DISTINCT LOWER(email) AS email
    FROM webinar_attendees
)
SELECT l.owner_id, COUNT(*) AS leads_attended
FROM leads AS l
JOIN attendees AS a ON a.email = LOWER(l.email)
WHERE l.owner_id IS NOT NULL
GROUP BY l.owner_id
ORDER BY leads_attended DESC, l.owner_id;
