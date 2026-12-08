-- SBP-B02-C03-E011-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E011 · Easy · Stock per warehouse
-- solution

SELECT warehouse_id,
       SUM(on_hand)  AS on_hand,
       SUM(reserved) AS reserved
FROM inventory
GROUP BY warehouse_id
ORDER BY warehouse_id;
