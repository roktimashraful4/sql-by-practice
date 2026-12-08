-- SBP-B02-C10-E014-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E014 · Hard · Deleting the extra copies
-- verification query (not printed; produces a number quoted in the text)

-- Setup: earlier steps this one depends on. Run in a scratch database,
-- or reload the data afterward with setup.sql.
-- from SBP-B02-C10-E014-S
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

-- This step
SELECT COUNT(*) AS remaining FROM import_leads;
