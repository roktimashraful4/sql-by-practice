-- SBP-B02-C06-E003-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E003 · Easy · Everyone marketing has reached
-- solution

SELECT COUNT(*) AS people
FROM (SELECT email FROM newsletter_subscribers
      UNION
      SELECT LOWER(email) FROM webinar_attendees) AS everyone;
