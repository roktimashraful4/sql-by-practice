-- SBP-B02-C12-E001-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E001 · Hard · The Q4 rep scorecard
-- verification query (not printed; produces a number quoted in the text)

SELECT (SELECT COUNT(*)
        FROM activities
        WHERE happened_at >= TIMESTAMPTZ '2025-10-01 00:00:00+00'
          AND happened_at <  TIMESTAMPTZ '2026-01-01 00:00:00+00') AS acts,
       (SELECT SUM(amount)
        FROM deals
        WHERE closed_on >= DATE '2025-10-01'
          AND closed_on <  DATE '2026-01-01') AS value;
