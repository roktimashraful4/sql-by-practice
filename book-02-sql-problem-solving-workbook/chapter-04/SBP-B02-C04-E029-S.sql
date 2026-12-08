-- SBP-B02-C04-E029-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E029 · Hard · How many people attended?
-- solution

SELECT COUNT(l.lead_id)                         AS join_rows,
       COUNT(DISTINCT l.lead_id)                AS leads_reached,
       COUNT(*) FILTER (WHERE l.lead_id IS NULL) AS attendances_without_lead
FROM webinar_attendees AS w
LEFT JOIN leads AS l ON LOWER(l.email) = LOWER(w.email);
