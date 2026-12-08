-- SBP-B02-C12-E012-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E012 · Expert · One person, four lists
-- additional step of the solution

WITH contacts AS (
    SELECT LOWER(TRIM(email)) AS email, 'leads' AS place FROM leads
    UNION ALL
    SELECT LOWER(TRIM(email)), 'imports' FROM import_leads
    WHERE NULLIF(TRIM(email), '') IS NOT NULL
    UNION ALL
    SELECT LOWER(TRIM(email)), 'newsletter' FROM newsletter_subscribers
    UNION ALL
    SELECT LOWER(TRIM(email)), 'webinars' FROM webinar_attendees
)
SELECT place_count, COUNT(*) AS people
FROM (SELECT email, COUNT(DISTINCT place) AS place_count FROM contacts
      GROUP BY email) AS p
GROUP BY place_count
ORDER BY place_count;
