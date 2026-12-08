-- SBP-B02-C05-E020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E020 · Hard · Which copies to delete
-- solution

SELECT w.attendance_id, w.email, w.webinar, w.attended_on
FROM webinar_attendees AS w
WHERE EXISTS (SELECT 1
              FROM webinar_attendees AS t
              WHERE LOWER(t.email) = LOWER(w.email)
                AND t.webinar      = w.webinar
                AND t.attended_on  = w.attended_on
                AND t.attendance_id < w.attendance_id)
ORDER BY w.attendance_id;
