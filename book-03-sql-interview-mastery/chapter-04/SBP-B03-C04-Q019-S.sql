-- SBP-B03-C04-Q019-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q019 · Medium · Code · Emails that collide ignoring case
-- model answer

SELECT LOWER(email) AS email_key,
       COUNT(*) AS accounts,
       string_agg(member_id::text, ', ' ORDER BY member_id) AS member_ids
FROM members
GROUP BY LOWER(email)
HAVING COUNT(*) > 1;
