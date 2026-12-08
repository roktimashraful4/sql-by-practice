-- SBP-B03-C03-Q018-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q018 · Medium · Predict · Two LEFT JOINs to the same parent
-- model answer

SELECT COUNT(*) AS result_rows
FROM members AS m
LEFT JOIN workouts AS w ON w.member_id = m.member_id
LEFT JOIN logins AS l ON l.member_id = m.member_id
WHERE m.member_id = 301;
