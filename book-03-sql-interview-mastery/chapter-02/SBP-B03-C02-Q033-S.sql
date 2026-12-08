-- SBP-B03-C02-Q033-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q033 · Easy · Concept · UNION and UNION ALL
-- model answer

SELECT
  (SELECT COUNT(*) FROM (SELECT member_id FROM challenge_entries WHERE challenge_id = 41
                         UNION ALL
                         SELECT member_id FROM challenge_entries WHERE challenge_id = 42) AS a)
    AS union_all_rows,
  (SELECT COUNT(*) FROM (SELECT member_id FROM challenge_entries WHERE challenge_id = 41
                         UNION
                         SELECT member_id FROM challenge_entries WHERE challenge_id = 42) AS u)
    AS union_rows;
