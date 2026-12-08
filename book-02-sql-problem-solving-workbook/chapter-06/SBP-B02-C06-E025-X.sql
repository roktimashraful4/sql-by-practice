-- SBP-B02-C06-E025-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E025 · Expert · Overlap between audiences
-- verification query (not printed; produces a number quoted in the text)

WITH audiences AS (
    SELECT 'newsletter' AS audience, email
    FROM newsletter_subscribers
    WHERE unsubscribed_on IS NULL
    UNION
    SELECT 'webinar', LOWER(email) FROM webinar_attendees
    UNION
    SELECT 'leads', LOWER(email)
    FROM leads
    WHERE status IN ('new', 'working', 'qualified')
)
SELECT MAX(n) AS biggest
FROM (SELECT COUNT(*) AS n
      FROM audiences AS a
      JOIN audiences AS b
        ON b.email = a.email AND a.audience < b.audience
      GROUP BY a.audience, b.audience) AS t;
