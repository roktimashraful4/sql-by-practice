-- SBP-B02-C11-D015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D015 · Hard · A flattering meeting rate
-- solution

SELECT COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE m.had_meeting) AS with_meeting,
       ROUND(100.0 * COUNT(*) FILTER (WHERE m.had_meeting) / COUNT(*), 1)
           AS pct_with_meeting
FROM leads AS l
CROSS JOIN LATERAL (
    SELECT EXISTS (SELECT 1 FROM activities AS a
                   WHERE a.lead_id = l.lead_id AND a.kind = 'meeting')
               AS had_meeting
) AS m;
