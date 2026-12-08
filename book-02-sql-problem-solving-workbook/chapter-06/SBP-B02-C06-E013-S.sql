-- SBP-B02-C06-E013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E013 · Medium · Duplicates in a set difference
-- solution

SELECT
  (SELECT COUNT(*) FROM (SELECT LOWER(email) FROM webinar_attendees
                         EXCEPT
                         SELECT email FROM newsletter_subscribers) AS x)
                             AS except_rows,
  (SELECT COUNT(*) FROM (SELECT LOWER(email) FROM webinar_attendees
                         EXCEPT ALL
                         SELECT email FROM newsletter_subscribers) AS y)
                             AS except_all_rows;
