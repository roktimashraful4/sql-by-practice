-- SBP-B02-C06-E004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E004 · Easy · All sign-ups, repeats included
-- solution

SELECT COUNT(*) AS signups
FROM (SELECT email FROM newsletter_subscribers
      UNION ALL
      SELECT email FROM webinar_attendees) AS rows_from_both;
