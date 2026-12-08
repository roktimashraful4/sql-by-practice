-- SBP-B02-C11-D012-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D012 · Hard · Leads with three current stages
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS disagreements
FROM (SELECT DISTINCT ON (lead_id) lead_id, stage
      FROM lead_stage_history
      ORDER BY lead_id, entered_at DESC) AS s
JOIN leads AS l USING (lead_id)
WHERE l.status <> s.stage;
