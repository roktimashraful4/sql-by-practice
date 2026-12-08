-- SBP-B02-C08-E012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E012 · Medium · Score quartiles
-- solution

SELECT quartile, COUNT(*) AS leads, MIN(score) AS min_score,
       MAX(score) AS max_score
FROM (SELECT score,
             NTILE(4) OVER (ORDER BY score DESC, lead_id) AS quartile
      FROM leads
      WHERE score IS NOT NULL) AS q
GROUP BY quartile
ORDER BY quartile;
