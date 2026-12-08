-- SBP-B03-C05-Q020-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q020 · Hard · Code · A referral chain to the root
-- model answer

WITH RECURSIVE chain AS (
    SELECT member_id, display_name, referred_by, 0 AS hops
    FROM members
    WHERE member_id = 312
    UNION ALL
    SELECT m.member_id, m.display_name, m.referred_by, c.hops + 1
    FROM members AS m
    JOIN chain AS c ON m.member_id = c.referred_by
)
SELECT hops, member_id, display_name
FROM chain
ORDER BY hops;
