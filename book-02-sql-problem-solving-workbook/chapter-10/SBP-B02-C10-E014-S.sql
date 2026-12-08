-- SBP-B02-C10-E014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E014 · Hard · Deleting the extra copies
-- solution

WITH removed AS (
    DELETE FROM import_leads
    WHERE import_id IN (
        SELECT import_id
        FROM (SELECT import_id,
                     ROW_NUMBER() OVER (PARTITION BY LOWER(TRIM(email))
                                        ORDER BY imported_at DESC, import_id)
                         AS copy_no
              FROM import_leads
              WHERE NULLIF(TRIM(email), '') IS NOT NULL) AS numbered
        WHERE copy_no > 1
    )
    RETURNING import_id, email
)
SELECT import_id, email
FROM removed
ORDER BY import_id;
