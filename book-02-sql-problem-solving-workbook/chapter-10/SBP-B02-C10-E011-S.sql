-- SBP-B02-C10-E011-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E011 · Medium · Removing a rep
-- solution

WITH q AS (
    DELETE FROM owner_quotas WHERE owner_id = 8 RETURNING owner_id
)
DELETE FROM owners
WHERE owner_id = 8
RETURNING owner_id;
