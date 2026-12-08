-- SBP-B03-C02-Q036-T
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q036 · Medium · Predict · Where NULLs sort
-- additional query in the answer

SELECT member_id, country
FROM members
WHERE member_id IN (303, 309, 310)
ORDER BY country DESC NULLS LAST;
