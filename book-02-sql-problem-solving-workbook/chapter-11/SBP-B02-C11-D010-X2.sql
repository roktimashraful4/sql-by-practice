-- SBP-B02-C11-D010-X2
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D010 · Hard · The accounts that vanished
-- verification query (not printed; produces a number quoted in the text)

SELECT SUM(amount) AS total FROM deals
WHERE closed_on >= DATE '2025-10-01' AND closed_on < DATE '2026-01-01';
