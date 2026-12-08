-- SBP-B02-C10-E008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E008 · Medium · A request to be forgotten
-- solution

WITH w AS (
    DELETE FROM webinar_attendees
    WHERE LOWER(TRIM(email)) = 'mei.tan@mail.example'
    RETURNING attendance_id
),
n AS (
    DELETE FROM newsletter_subscribers
    WHERE LOWER(TRIM(email)) = 'mei.tan@mail.example'
    RETURNING email
)
SELECT (SELECT COUNT(*) FROM w) AS webinar_rows,
       (SELECT COUNT(*) FROM n) AS newsletter_rows;
