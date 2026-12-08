-- SBP-B02-C06-E019-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E019 · Hard · On exactly one list
-- solution

SELECT email, 'newsletter' AS only_on
FROM (SELECT email FROM newsletter_subscribers
      EXCEPT
      SELECT LOWER(email) FROM webinar_attendees) AS news_only
UNION ALL
SELECT email, 'webinar'
FROM (SELECT LOWER(email) AS email FROM webinar_attendees
      EXCEPT
      SELECT email FROM newsletter_subscribers) AS web_only
ORDER BY email;
