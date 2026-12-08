-- SBP-B02-C10-E005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E005 · Medium · Next quarter's quotas
-- solution

INSERT INTO owner_quotas (owner_id, quarter_start, quota)
SELECT owner_id, DATE '2026-01-01', ROUND(quota * 1.10, -3)
FROM owner_quotas
WHERE quarter_start = DATE '2025-10-01'
ORDER BY owner_id
RETURNING owner_id, quarter_start, quota;
