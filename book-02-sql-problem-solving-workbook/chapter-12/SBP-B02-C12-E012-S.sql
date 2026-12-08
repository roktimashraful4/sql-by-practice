-- SBP-B02-C12-E012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E012 · Expert · One person, four lists
-- solution

WITH contacts AS (
    SELECT LOWER(TRIM(email)) AS email, 'leads' AS place FROM leads
    UNION ALL
    SELECT LOWER(TRIM(email)), 'imports' FROM import_leads
    WHERE NULLIF(TRIM(email), '') IS NOT NULL
    UNION ALL
    SELECT LOWER(TRIM(email)), 'newsletter' FROM newsletter_subscribers
    UNION ALL
    SELECT LOWER(TRIM(email)), 'webinars' FROM webinar_attendees
),
people AS (
    SELECT email,
           COUNT(DISTINCT place) AS place_count,
           string_agg(DISTINCT place, ', ' ORDER BY place) AS places
    FROM contacts
    GROUP BY email
)
SELECT email, places FROM people WHERE place_count >= 3 ORDER BY email;
