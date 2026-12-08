-- SBP-B02-C12-E025-E
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E025 · Expert · Capstone: repair the Q4 operations report
-- additional step of the solution

WITH report AS (
    SELECT o.team, l.lead_id FROM leads AS l
    JOIN owners AS o ON o.owner_id = l.owner_id
)
SELECT 'new leads (assigned)' AS measure,
       (SELECT COUNT(*) FROM leads
        WHERE owner_id IS NOT NULL
          AND created_at >= TIMESTAMPTZ '2025-10-01 00:00:00+00'
          AND created_at <  TIMESTAMPTZ '2026-01-01 00:00:00+00')
           AS company_total
UNION ALL
SELECT 'activities',
       (SELECT COUNT(*) FROM activities
        WHERE happened_at >= TIMESTAMPTZ '2025-10-01 00:00:00+00'
          AND happened_at <  TIMESTAMPTZ '2026-01-01 00:00:00+00')
UNION ALL
SELECT 'deals',
       (SELECT COUNT(*) FROM deals
        WHERE closed_on >= DATE '2025-10-01' AND closed_on < DATE '2026-01-01')
UNION ALL
SELECT 'value',
       (SELECT SUM(amount) FROM deals
        WHERE closed_on >= DATE '2025-10-01' AND closed_on < DATE '2026-01-01')
UNION ALL
SELECT 'decided (won or lost entries)',
       (SELECT COUNT(*) FROM lead_stage_history
        WHERE stage IN ('won', 'lost')
          AND entered_at >= TIMESTAMPTZ '2025-10-01 00:00:00+00'
          AND entered_at <  TIMESTAMPTZ '2026-01-01 00:00:00+00'
          AND lead_id IN (SELECT lead_id FROM report));
