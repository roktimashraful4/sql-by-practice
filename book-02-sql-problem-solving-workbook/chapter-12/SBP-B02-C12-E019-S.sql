-- SBP-B02-C12-E019-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E019 · Expert · Auditing the stage history
-- solution

WITH moves AS (
    SELECT lead_id, stage, entered_at,
           LAG(stage)
               OVER (PARTITION BY lead_id ORDER BY entered_at) AS prev_stage,
           ROW_NUMBER() OVER (PARTITION BY lead_id ORDER BY entered_at) AS step
    FROM lead_stage_history
),
allowed (prev_stage, stage) AS (
    VALUES ('new', 'working'), ('working', 'qualified'), ('working', 'lost'),
           ('qualified', 'won'), ('qualified', 'lost'), ('lost', 'working')
),
latest AS (
    SELECT DISTINCT ON (lead_id) lead_id, stage, entered_at
    FROM lead_stage_history ORDER BY lead_id, entered_at DESC
)
SELECT check_name, failures FROM (
    SELECT 1 AS k, 'lead has history' AS check_name,
           COUNT(*) FILTER (WHERE NOT EXISTS (SELECT 1
                                              FROM lead_stage_history AS h
                                              WHERE h.lead_id = l.lead_id))
               AS failures
    FROM leads AS l
    UNION ALL
    SELECT 2, 'history starts with new at created_at',
           COUNT(*) FILTER (WHERE m.stage <> 'new'
                            OR m.entered_at <> l.created_at)
    FROM moves AS m JOIN leads AS l ON l.lead_id = m.lead_id
    WHERE m.step = 1
    UNION ALL
    SELECT 3, 'transition is allowed',
           COUNT(*) FILTER (WHERE a.stage IS NULL)
    FROM moves AS m
    LEFT JOIN allowed AS a ON a.prev_stage = m.prev_stage AND a.stage = m.stage
    WHERE m.prev_stage IS NOT NULL
    UNION ALL
    SELECT 4, 'status equals latest stage',
           COUNT(*) FILTER (WHERE l.status IS DISTINCT FROM t.stage)
    FROM leads AS l LEFT JOIN latest AS t ON t.lead_id = l.lead_id
    UNION ALL
    SELECT 5, 'won lead has one deal on its won date',
           COUNT(*) FILTER (WHERE w.deals <> 1 OR NOT w.same_day)
    FROM leads AS l
    CROSS JOIN LATERAL (
        SELECT (SELECT COUNT(*) FROM deals AS d
                WHERE d.lead_id = l.lead_id) AS deals,
               EXISTS (SELECT 1
                       FROM deals AS d
                       JOIN lead_stage_history AS h
                         ON h.lead_id = d.lead_id AND h.stage = 'won'
                       WHERE d.lead_id = l.lead_id
                         AND d.closed_on
                             = (h.entered_at AT TIME ZONE 'UTC')::date)
                   AS same_day
    ) AS w
    WHERE l.status = 'won'
    UNION ALL
    SELECT 6, 'info: reopened leads',
           COUNT(*) FILTER (WHERE prev_stage = 'lost' AND stage = 'working')
    FROM moves
) AS checks
ORDER BY k;
