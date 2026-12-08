-- SBP-B03-C03-Q021-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q021 · Medium · Code · Who referred whom
-- model answer

SELECT m.member_id,
       m.display_name,
       r.display_name AS referred_by_name
FROM members AS m
JOIN members AS r ON r.member_id = m.referred_by
ORDER BY m.member_id;
