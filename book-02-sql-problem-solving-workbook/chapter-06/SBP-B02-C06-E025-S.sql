-- SBP-B02-C06-E025-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E025 · Expert · Overlap between audiences
-- solution

SELECT pairs.audience_a, pairs.audience_b,
       sa.size AS size_a, sb.size AS size_b,
       COALESCE(ov.overlap, 0) AS overlap
FROM (SELECT x.audience AS audience_a, y.audience AS audience_b
      FROM (VALUES ('leads'), ('newsletter'), ('webinar')) AS x (audience)
      JOIN (VALUES ('leads'), ('newsletter'), ('webinar')) AS y (audience)
        ON x.audience < y.audience) AS pairs
JOIN (SELECT audience, COUNT(*) AS size
      FROM (SELECT DISTINCT 'newsletter' AS audience, email
            FROM newsletter_subscribers
            WHERE unsubscribed_on IS NULL
            UNION
            SELECT 'webinar', LOWER(email) FROM webinar_attendees
            UNION
            SELECT 'leads', LOWER(email) FROM leads
            WHERE status IN ('new', 'working', 'qualified')) AS aud
      GROUP BY audience) AS sa ON sa.audience = pairs.audience_a
JOIN (SELECT audience, COUNT(*) AS size
      FROM (SELECT DISTINCT 'newsletter' AS audience, email
            FROM newsletter_subscribers
            WHERE unsubscribed_on IS NULL
            UNION
            SELECT 'webinar', LOWER(email) FROM webinar_attendees
            UNION
            SELECT 'leads', LOWER(email) FROM leads
            WHERE status IN ('new', 'working', 'qualified')) AS aud
      GROUP BY audience) AS sb ON sb.audience = pairs.audience_b
LEFT JOIN (SELECT a.audience AS audience_a, b.audience AS audience_b,
                  COUNT(*) AS overlap
           FROM (SELECT 'newsletter' AS audience, email
                 FROM newsletter_subscribers
                 WHERE unsubscribed_on IS NULL
                 UNION
                 SELECT 'webinar', LOWER(email) FROM webinar_attendees
                 UNION
                 SELECT 'leads', LOWER(email) FROM leads
                 WHERE status IN ('new', 'working', 'qualified')) AS a
           JOIN (SELECT 'newsletter' AS audience, email
                 FROM newsletter_subscribers
                 WHERE unsubscribed_on IS NULL
                 UNION
                 SELECT 'webinar', LOWER(email) FROM webinar_attendees
                 UNION
                 SELECT 'leads', LOWER(email) FROM leads
                 WHERE status IN ('new', 'working', 'qualified')) AS b
             ON b.email = a.email AND a.audience < b.audience
           GROUP BY a.audience, b.audience) AS ov
       ON ov.audience_a = pairs.audience_a AND ov.audience_b = pairs.audience_b
ORDER BY pairs.audience_a, pairs.audience_b;
