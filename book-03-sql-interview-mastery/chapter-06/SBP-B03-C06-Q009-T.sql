-- SBP-B03-C06-Q009-T
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q009 · Medium · Code · Deduplicate and keep the latest
-- additional query in the answer

SELECT member_id, email, signed_up_at::date AS signed_up,
       ROW_NUMBER() OVER (ORDER BY signed_up_at DESC, member_id DESC) AS rn
FROM members
WHERE LOWER(email) = 'quinn.ross@example.com'
ORDER BY rn;
