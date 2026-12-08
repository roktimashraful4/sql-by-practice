-- SBP-B02-C10-E016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E016 · Hard · Winning a deal, all of it
-- solution

WITH won AS (
    UPDATE leads
    SET status = 'won'
    WHERE lead_id = 2035
      AND status IN ('new', 'working', 'qualified')
    RETURNING lead_id
),
hist AS (
    INSERT INTO lead_stage_history (lead_id, stage, entered_at)
    SELECT lead_id, 'won', TIMESTAMPTZ '2026-01-15 16:00:00+00' FROM won
),
deal AS (
    INSERT INTO deals (deal_id, lead_id, plan, amount, contract_months,
                       closed_on)
    SELECT 4010, lead_id, 'growth', 24000, 12, DATE '2026-01-15' FROM won
)
SELECT COUNT(*) AS leads_won FROM won;

SELECT l.lead_id, l.status,
       (SELECT h.stage FROM lead_stage_history AS h
        WHERE h.lead_id = l.lead_id
        ORDER BY h.entered_at DESC LIMIT 1) AS last_stage,
       (SELECT COUNT(*) FROM deals AS d WHERE d.lead_id = l.lead_id) AS deals
FROM leads AS l
WHERE l.lead_id = 2035;
