-- SBP-B02-C08-E023-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E023 · Hard · Above their channel's average
-- solution

SELECT lead_id, source, score, ROUND(source_avg, 1) AS source_avg
FROM (SELECT lead_id, source, score,
             AVG(score) OVER (PARTITION BY source) AS source_avg
      FROM leads) AS s
WHERE score > source_avg
ORDER BY source, score DESC, lead_id;
