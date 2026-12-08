-- SBP-B02-C12-E012-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E012 · Expert · One person, four lists
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(DISTINCT email) AS people
FROM (SELECT LOWER(TRIM(email)) AS email FROM leads
      UNION ALL
      SELECT LOWER(TRIM(email))
      FROM import_leads
      WHERE NULLIF(TRIM(email), '') IS NOT NULL
      UNION ALL
      SELECT LOWER(TRIM(email)) FROM newsletter_subscribers
      UNION ALL
      SELECT LOWER(TRIM(email)) FROM webinar_attendees) AS t;
