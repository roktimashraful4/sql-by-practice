-- SBP-B03-C07-Q011-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q011 · Medium · Debug · A unique email index that won't build
-- model answer

SELECT LOWER(email) AS email_key,
       array_agg(member_id ORDER BY member_id) AS member_ids
FROM members
GROUP BY LOWER(email)
HAVING COUNT(*) > 1;
