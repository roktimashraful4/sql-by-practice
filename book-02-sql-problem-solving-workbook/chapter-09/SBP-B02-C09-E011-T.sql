-- SBP-B02-C09-E011-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E011 · Hard · Months in New York time
-- additional step of the solution

SELECT lead_id, created_at,
       date_trunc('month', created_at)::date AS utc_month,
       date_trunc('month',
                  created_at AT TIME ZONE 'America/New_York')::date
                      AS new_york_month
FROM leads
WHERE date_trunc('month', created_at)
   <> date_trunc('month', created_at AT TIME ZONE 'America/New_York')
ORDER BY created_at;
