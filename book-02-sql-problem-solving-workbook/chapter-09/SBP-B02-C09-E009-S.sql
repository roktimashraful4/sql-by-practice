-- SBP-B02-C09-E009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E009 · Medium · How fast does a lead get a first touch?
-- solution

WITH first_touch AS (
    SELECT l.lead_id, l.source, l.created_at, MIN(a.happened_at) AS first_at
    FROM leads AS l
    LEFT JOIN activities AS a ON a.lead_id = l.lead_id
    GROUP BY l.lead_id, l.source, l.created_at
)
SELECT source,
       COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE first_at IS NULL) AS untouched,
       ROUND((percentile_cont(0.5) WITHIN GROUP
              (ORDER BY EXTRACT(EPOCH FROM first_at
                                - created_at) / 3600))::numeric, 1)
           AS median_hours
FROM first_touch
GROUP BY source
ORDER BY median_hours;
