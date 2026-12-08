-- SBP-B02-C08-E028-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E028 · Expert · Rank the duplicates instead of hiding them
-- solution

SELECT import_id, clean_email, copy_no, copies, copy_no = 1 AS survives
FROM (SELECT import_id,
             LOWER(TRIM(email)) AS clean_email,
             ROW_NUMBER() OVER (PARTITION BY LOWER(TRIM(email))
                                ORDER BY imported_at DESC, import_id)
                 AS copy_no,
             COUNT(*)     OVER (PARTITION BY LOWER(TRIM(email))) AS copies
      FROM import_leads
      WHERE NULLIF(TRIM(email), '') IS NOT NULL) AS r
ORDER BY clean_email, copy_no;
