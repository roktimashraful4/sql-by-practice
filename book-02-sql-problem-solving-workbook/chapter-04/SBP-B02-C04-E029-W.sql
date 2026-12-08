-- SBP-B02-C04-E029-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E029 · Hard · How many people attended?
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS join_rows
FROM webinar_attendees AS w
JOIN leads AS l ON LOWER(l.email) = LOWER(w.email);
