-- SBP-B02-C12-E008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E008 · Hard · The longest quiet stretch
-- solution

WITH days AS (
    SELECT DISTINCT owner_id, (happened_at AT TIME ZONE 'UTC')::date AS day
    FROM activities
    WHERE happened_at >= TIMESTAMPTZ '2025-10-01 00:00:00+00'
      AND happened_at <  TIMESTAMPTZ '2026-01-01 00:00:00+00'
    UNION
    SELECT owner_id, DATE '2025-09-30' FROM owners
    UNION
    SELECT owner_id, DATE '2026-01-01' FROM owners
),
gaps AS (
    SELECT owner_id, day,
           LEAD(day) OVER (PARTITION BY owner_id ORDER BY day) AS next_day
    FROM days
),
longest AS (
    SELECT DISTINCT ON (owner_id)
           owner_id,
           next_day - day - 1 AS quiet_days,
           day + 1 AS quiet_from,
           next_day - 1 AS quiet_to
    FROM gaps
    WHERE next_day IS NOT NULL AND next_day - day > 1
    ORDER BY owner_id, next_day - day DESC, day
)
SELECT owner_id, quiet_days, quiet_from, quiet_to
FROM longest
ORDER BY quiet_days DESC, owner_id;
