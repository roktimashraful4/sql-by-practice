-- SBP-B02-C10-E019-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E019 · Expert · Undoing a bad script
-- the query as given in the problem

-- Setup: earlier steps this one depends on. Run in a scratch database,
-- or reload the data afterward with setup.sql.
-- from SBP-B02-C10-E019-W
UPDATE leads SET status = 'working' WHERE source = 'web' AND status = 'new';
-- from SBP-B02-C10-E019-S
WITH latest AS (
    SELECT DISTINCT ON (lead_id) lead_id, stage
    FROM lead_stage_history
    ORDER BY lead_id, entered_at DESC
),
repaired AS (
    UPDATE leads AS l
    SET status = h.stage
    FROM latest AS h, leads AS before
    WHERE h.lead_id = l.lead_id
      AND before.lead_id = l.lead_id
      AND l.status <> h.stage
    RETURNING l.lead_id, before.status AS was, l.status AS now
)
SELECT lead_id, was, now FROM repaired ORDER BY lead_id;

-- This step
SELECT COUNT(*) AS mismatches
FROM leads AS l
WHERE l.status IS DISTINCT FROM (SELECT h.stage FROM lead_stage_history AS h
                                 WHERE h.lead_id = l.lead_id
                                 ORDER BY h.entered_at DESC LIMIT 1);
