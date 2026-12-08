-- SBP-B02-C08-E022-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E022 · Hard · Longest drought between wins
-- solution

SELECT owner_id, COUNT(*) AS deals, MAX(gap) AS longest_gap_days
FROM (SELECT l.owner_id, d.closed_on,
             d.closed_on - LAG(d.closed_on) OVER (PARTITION BY l.owner_id
                                                  ORDER BY d.closed_on,
                                                  d.deal_id) AS gap
      FROM deals AS d
      JOIN leads AS l ON l.lead_id = d.lead_id) AS g
GROUP BY owner_id
HAVING COUNT(*) >= 2
ORDER BY longest_gap_days DESC, owner_id;
