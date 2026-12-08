-- SBP-B02-C10-E018-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E018 · Hard · Adding a rule to dirty data
-- additional step of the solution
-- This statement is expected to FAIL; the book prints the error it raises.

-- Setup: earlier steps this one depends on. Run in a scratch database,
-- or reload the data afterward with setup.sql.
-- from SBP-B02-C10-E018-S
DELETE FROM webinar_attendees AS w
WHERE EXISTS (SELECT 1 FROM webinar_attendees AS e
              WHERE LOWER(TRIM(e.email)) = LOWER(TRIM(w.email))
                AND e.webinar = w.webinar
                AND e.attendance_id < w.attendance_id)
RETURNING attendance_id, email, webinar;

CREATE UNIQUE INDEX webinar_once_per_person
    ON webinar_attendees (LOWER(TRIM(email)), webinar);

-- This step
INSERT INTO webinar_attendees (attendance_id, email, webinar, attended_on)
VALUES (15, 'Mei.Tan@mail.example', 'Pipeline Hygiene', DATE '2025-11-05');
