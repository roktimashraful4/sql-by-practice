-- SBP-B02-C02-E019-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E019 · Medium · Why lumen labs comes last
-- verification query (not printed; produces a number quoted in the text)

SELECT position
FROM (SELECT name,
             ROW_NUMBER() OVER (ORDER BY LOWER(name), account_id) AS position
      FROM accounts) AS t
WHERE name = 'lumen labs';
