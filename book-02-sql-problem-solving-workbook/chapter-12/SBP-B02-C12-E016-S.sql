-- SBP-B02-C12-E016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E016 · Expert · The Q4 pipeline waterfall
-- solution

WITH bounds AS (
    SELECT TIMESTAMPTZ '2025-10-01 00:00:00+00' AS q_start,
           TIMESTAMPTZ '2026-01-01 00:00:00+00' AS q_end
),
at_start AS (
    SELECT DISTINCT ON (h.lead_id) h.lead_id, h.stage
    FROM lead_stage_history AS h, bounds AS b
    WHERE h.entered_at < b.q_start
    ORDER BY h.lead_id, h.entered_at DESC
),
at_end AS (
    SELECT DISTINCT ON (h.lead_id) h.lead_id, h.stage
    FROM lead_stage_history AS h, bounds AS b
    WHERE h.entered_at < b.q_end
    ORDER BY h.lead_id, h.entered_at DESC
),
moves AS (
    SELECT h.stage, h.entered_at,
           LAG(h.stage)
               OVER (PARTITION BY h.lead_id
                     ORDER BY h.entered_at) AS prev_stage
    FROM lead_stage_history AS h
),
flows AS (
    SELECT COUNT(*) FILTER (WHERE m.prev_stage IS NULL) AS created,
           COUNT(*) FILTER (WHERE m.prev_stage = 'lost'
                            AND m.stage = 'working') AS reopened,
           COUNT(*) FILTER (WHERE m.stage
                            = 'won')                               AS won,
           COUNT(*) FILTER (WHERE m.stage
                            = 'lost')                              AS lost
    FROM moves AS m, bounds AS b
    WHERE m.entered_at >= b.q_start AND m.entered_at < b.q_end
)
SELECT s.open_start, f.created, f.reopened, f.won, f.lost, e.open_end,
       s.open_start + f.created + f.reopened - f.won
           - f.lost = e.open_end AS balances
FROM (SELECT COUNT(*) AS open_start FROM at_start
      WHERE stage IN ('new', 'working', 'qualified')) AS s,
     (SELECT COUNT(*) AS open_end FROM at_end
      WHERE stage IN ('new', 'working', 'qualified')) AS e,
     flows AS f;
