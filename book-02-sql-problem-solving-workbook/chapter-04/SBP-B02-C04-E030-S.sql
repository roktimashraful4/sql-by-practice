-- SBP-B02-C04-E030-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E030 · Hard · Newsletter versus lead list
-- solution

SELECT COALESCE(n.email, LOWER(l.email)) AS email,
       n.email IS NOT NULL               AS on_newsletter,
       l.lead_id IS NOT NULL             AS is_lead
FROM newsletter_subscribers AS n
FULL JOIN leads AS l ON LOWER(l.email) = n.email
WHERE n.email IS NULL OR l.lead_id IS NULL
ORDER BY email;
