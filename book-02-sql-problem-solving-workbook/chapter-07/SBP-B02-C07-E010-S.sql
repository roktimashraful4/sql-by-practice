-- SBP-B02-C07-E010-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E010 · Medium · The audience overlap, rewritten
-- solution

WITH aud AS (
    SELECT 'newsletter' AS audience, email
    FROM newsletter_subscribers WHERE unsubscribed_on IS NULL
    UNION
    SELECT 'webinar', LOWER(email) FROM webinar_attendees
    UNION
    SELECT 'leads', LOWER(email) FROM leads
    WHERE status IN ('new', 'working', 'qualified')
),
sizes AS (
    SELECT audience, COUNT(*) AS size FROM aud GROUP BY audience
),
pairs AS (
    SELECT x.audience AS audience_a, y.audience AS audience_b
    FROM sizes AS x JOIN sizes AS y ON x.audience < y.audience
),
shared AS (
    SELECT a.audience AS audience_a, b.audience AS audience_b,
           COUNT(*) AS overlap
    FROM aud AS a JOIN aud AS b ON b.email = a.email
        AND a.audience < b.audience
    GROUP BY a.audience, b.audience
)
SELECT p.audience_a, p.audience_b, sa.size AS size_a, sb.size AS size_b,
       COALESCE(o.overlap, 0) AS overlap
FROM pairs AS p
JOIN sizes AS sa ON sa.audience = p.audience_a
JOIN sizes AS sb ON sb.audience = p.audience_b
LEFT JOIN shared AS o USING (audience_a, audience_b)
ORDER BY p.audience_a, p.audience_b;
