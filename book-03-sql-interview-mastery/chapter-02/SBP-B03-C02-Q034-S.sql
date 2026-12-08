-- SBP-B03-C02-Q034-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q034 · Easy · Code · Find an email whatever its case
-- model answer

SELECT member_id, email, signed_up_at
FROM members
WHERE LOWER(email) = LOWER('Quinn.Ross@example.com')
ORDER BY member_id;
