-- SBP-B02-C11-D015-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D015 · Hard · A flattering meeting rate
-- the query as given in the problem

SELECT ROUND(100.0 * COUNT(DISTINCT lead_id) FILTER (WHERE kind = 'meeting')
             / COUNT(DISTINCT lead_id), 1) AS pct_with_meeting
FROM activities;
