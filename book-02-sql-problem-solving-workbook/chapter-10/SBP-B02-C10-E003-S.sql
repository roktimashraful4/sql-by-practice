-- SBP-B02-C10-E003-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E003 · Easy · Removing the empty import
-- solution

DELETE FROM import_leads
WHERE NULLIF(TRIM(full_name), '') IS NULL
  AND NULLIF(TRIM(email), '')     IS NULL
  AND NULLIF(TRIM(company), '')   IS NULL
  AND NULLIF(TRIM(source), '')    IS NULL
RETURNING *;
