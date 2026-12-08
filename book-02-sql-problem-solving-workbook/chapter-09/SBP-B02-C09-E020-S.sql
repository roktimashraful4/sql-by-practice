-- SBP-B02-C09-E020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E020 · Expert · An engagement cohort table
-- solution

WITH lead_cohort AS (
    SELECT lead_id, date_trunc('month', created_at)::date AS cohort FROM leads
),
cohort_size AS (
    SELECT cohort, COUNT(*) AS leads FROM lead_cohort GROUP BY cohort
),
touches AS (
    SELECT c.cohort, a.lead_id,
           (EXTRACT(YEAR FROM age(date_trunc('month', a.happened_at),
                                  c.cohort)) * 12
            + EXTRACT(MONTH FROM age(date_trunc('month', a.happened_at),
                                     c.cohort)))::int
               AS month_offset
    FROM activities AS a
    JOIN lead_cohort AS c ON c.lead_id = a.lead_id
),
last_month AS (
    SELECT date_trunc('month', MAX(happened_at))::date AS last_month
    FROM activities
),
cells AS (
    SELECT s.cohort, s.leads, o.month_offset,
           COUNT(DISTINCT t.lead_id) AS active
    FROM cohort_size AS s
    CROSS JOIN generate_series(0, 3) AS o(month_offset)
    LEFT JOIN touches AS t ON t.cohort = s.cohort
        AND t.month_offset = o.month_offset
    GROUP BY s.cohort, s.leads, o.month_offset
)
SELECT c.cohort, c.leads,
       MAX(CASE WHEN c.month_offset = 0
                THEN ROUND(100.0 * c.active / c.leads) END) AS m0_pct,
       MAX(CASE WHEN c.month_offset = 1
                 AND c.cohort + INTERVAL '1 month'  <= lm.last_month
                THEN ROUND(100.0 * c.active / c.leads) END) AS m1_pct,
       MAX(CASE WHEN c.month_offset = 2
                 AND c.cohort + INTERVAL '2 months' <= lm.last_month
                THEN ROUND(100.0 * c.active / c.leads) END) AS m2_pct,
       MAX(CASE WHEN c.month_offset = 3
                 AND c.cohort + INTERVAL '3 months' <= lm.last_month
                THEN ROUND(100.0 * c.active / c.leads) END) AS m3_pct
FROM cells AS c
CROSS JOIN last_month AS lm
GROUP BY c.cohort, c.leads
ORDER BY c.cohort;
