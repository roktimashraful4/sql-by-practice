-- SBP-B02-C12-E004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E004 · Hard · What the webinars brought in
-- solution

WITH regs AS (
    SELECT webinar, COUNT(*) AS registrations FROM webinar_attendees
    GROUP BY webinar
),
people AS (
    SELECT DISTINCT webinar, LOWER(TRIM(email)) AS email FROM webinar_attendees
)
SELECT p.webinar,
       r.registrations,
       COUNT(*) AS people,
       COUNT(l.lead_id) AS leads,
       COUNT(d.deal_id) AS won,
       COALESCE(SUM(d.amount), 0) AS deal_value
FROM people AS p
JOIN regs AS r ON r.webinar = p.webinar
LEFT JOIN leads AS l ON LOWER(l.email) = p.email
LEFT JOIN deals AS d ON d.lead_id = l.lead_id
GROUP BY p.webinar, r.registrations
ORDER BY p.webinar;
