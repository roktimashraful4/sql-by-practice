-- SBP-B01-C12-E005
-- SQL by Practice, Book 01 · Chapter 12
-- exercise solution: Count both ways

SELECT (SELECT COUNT(*)
        FROM (SELECT email FROM spring_campaign
              UNION ALL
              SELECT email FROM summer_campaign) AS a) AS union_all_rows,
       (SELECT COUNT(*)
        FROM (SELECT email FROM spring_campaign
              UNION
              SELECT email FROM summer_campaign) AS u) AS union_rows;
