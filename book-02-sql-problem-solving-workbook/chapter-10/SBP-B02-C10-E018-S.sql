-- SBP-B02-C10-E018-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E018 · Hard · Adding a rule to dirty data
-- solution

DELETE FROM webinar_attendees AS w
WHERE EXISTS (SELECT 1 FROM webinar_attendees AS e
              WHERE LOWER(TRIM(e.email)) = LOWER(TRIM(w.email))
                AND e.webinar = w.webinar
                AND e.attendance_id < w.attendance_id)
RETURNING attendance_id, email, webinar;

CREATE UNIQUE INDEX webinar_once_per_person
    ON webinar_attendees (LOWER(TRIM(email)), webinar);
