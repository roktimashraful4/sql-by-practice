-- SBP-B02-C10-E015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E015 · Hard · From import to lead
-- solution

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
WITH new_leads AS (
    INSERT INTO leads (lead_id, full_name, email, source, status, created_at)
    SELECT (SELECT MAX(lead_id) FROM leads) + ROW_NUMBER()
        OVER (ORDER BY i.import_id),
           initcap(TRIM(i.full_name)),
           LOWER(TRIM(i.email)),
           LOWER(TRIM(i.source)),
           'new',
           i.imported_at
    FROM import_leads AS i
    WHERE NULLIF(TRIM(i.full_name), '') IS NOT NULL
      AND NULLIF(TRIM(i.email), '')     IS NOT NULL
      AND NOT EXISTS (SELECT 1 FROM leads AS l
                      WHERE LOWER(l.email) = LOWER(TRIM(i.email)))
    RETURNING lead_id, full_name, email, source, created_at
),
history AS (
    INSERT INTO lead_stage_history (lead_id, stage, entered_at)
    SELECT lead_id, 'new', created_at FROM new_leads
)
SELECT lead_id, full_name, email, source
FROM new_leads
ORDER BY lead_id;
