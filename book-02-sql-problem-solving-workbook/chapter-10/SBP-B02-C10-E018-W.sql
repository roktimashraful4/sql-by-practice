-- SBP-B02-C10-E018-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E018 · Hard · Adding a rule to dirty data
-- the query as given in the problem
-- This statement is expected to FAIL; the book prints the error it raises.

CREATE UNIQUE INDEX webinar_once_per_person
    ON webinar_attendees (LOWER(TRIM(email)), webinar);
