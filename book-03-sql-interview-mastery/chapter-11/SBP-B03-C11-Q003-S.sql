-- SBP-B03-C11-Q003-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q003 · Medium · Debug · Support can't find Quinn
-- model answer

SELECT member_id, email
FROM members
WHERE LOWER(email) = LOWER('Quinn.Ross@example.com')
ORDER BY member_id;
