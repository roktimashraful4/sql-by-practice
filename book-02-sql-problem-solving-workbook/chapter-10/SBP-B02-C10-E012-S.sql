-- SBP-B02-C10-E012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E012 · Medium · Credit for showing up
-- solution

WITH bumped AS (
    UPDATE leads AS l
    SET score = LEAST(l.score + 10, 100)
    WHERE l.score IS NOT NULL
      AND EXISTS (SELECT 1 FROM webinar_attendees AS w
                  WHERE LOWER(TRIM(w.email)) = LOWER(l.email))
    RETURNING l.lead_id, l.score
)
SELECT lead_id, score
FROM bumped
ORDER BY lead_id;
