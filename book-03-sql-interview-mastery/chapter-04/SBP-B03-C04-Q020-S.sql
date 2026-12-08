-- SBP-B03-C04-Q020-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q020 · Medium · Predict · Grouping by name
-- model answer

SELECT COUNT(*) AS name_groups,
       COUNT(*) FILTER (WHERE display_name = 'Quinn Ross') AS quinn_rows,
       MAX(logins) FILTER (WHERE display_name = 'Quinn Ross') AS quinn_logins
FROM (SELECT m.display_name, COUNT(*) AS logins
      FROM logins AS l
      JOIN members AS m ON m.member_id = l.member_id
      GROUP BY m.display_name) AS by_name;
