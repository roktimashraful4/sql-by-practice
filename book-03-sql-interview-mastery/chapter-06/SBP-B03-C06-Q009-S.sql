-- SBP-B03-C06-Q009-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q009 · Medium · Code · Deduplicate and keep the latest
-- model answer

WITH ranked AS (
  SELECT member_id, display_name, email, signed_up_at,
         ROW_NUMBER() OVER (PARTITION BY LOWER(email)
                            ORDER BY signed_up_at DESC, member_id DESC) AS rn
  FROM members
)
SELECT member_id, display_name, email
FROM ranked
WHERE rn = 1
ORDER BY member_id;
