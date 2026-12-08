-- SBP-B02-C11-D008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D008 · Medium · Cold leads that were never scored
-- solution

SELECT CASE WHEN score IS NULL THEN 'unscored'
            WHEN score >= 80  THEN 'hot'
            WHEN score >= 50  THEN 'warm'
            ELSE 'cold' END AS band,
       COUNT(*) AS leads
FROM leads
GROUP BY 1
ORDER BY 1;
