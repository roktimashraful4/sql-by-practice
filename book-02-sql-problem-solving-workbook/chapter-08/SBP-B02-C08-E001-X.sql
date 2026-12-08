-- SBP-B02-C08-E001-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E001 · Easy · Numbering each lead's activities
-- verification query (not printed; produces a number quoted in the text)

SELECT MAX(touch_no) FILTER (WHERE activity_id = 3007) AS t3007,
       MAX(touch_no) FILTER (WHERE activity_id = 3008) AS t3008
FROM (SELECT activity_id,
             ROW_NUMBER() OVER (PARTITION BY lead_id
                                ORDER BY happened_at, activity_id) AS touch_no
      FROM activities) AS t;
