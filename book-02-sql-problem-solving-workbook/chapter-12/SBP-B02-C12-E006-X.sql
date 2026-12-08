-- SBP-B02-C12-E006-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E006 · Hard · Leave taken in Q1
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS days
FROM generate_series(DATE '2025-12-29', DATE '2026-01-02',
                     INTERVAL '1 day') AS d
WHERE d >= DATE '2026-01-01'
  AND EXTRACT(ISODOW FROM d) < 6;
