-- SBP-B02-C06-E022-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E022 · Hard · A running count, the old way
-- solution

SELECT d.deal_id, d.closed_on,
       (SELECT COUNT(*)
        FROM deals AS x
        WHERE x.closed_on <= d.closed_on) AS deals_to_date
FROM deals AS d
ORDER BY d.closed_on, d.deal_id;
