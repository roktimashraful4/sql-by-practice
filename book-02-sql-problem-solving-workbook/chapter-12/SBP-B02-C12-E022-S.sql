-- SBP-B02-C12-E022-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E022 · Expert · A data-quality scorecard
-- solution

WITH latest_salary AS (
    SELECT DISTINCT ON (employee_id) employee_id, salary
    FROM salary_history ORDER BY employee_id, effective_from DESC
),
rules AS (
    SELECT 'lead without owner' AS rule, 'leads' AS table_name,
           COUNT(*) FILTER (WHERE owner_id IS NULL) AS failing,
           COUNT(*) AS checked FROM leads
    UNION ALL
    SELECT 'lead without account', 'leads',
           COUNT(*) FILTER (WHERE account_id IS NULL), COUNT(*) FROM leads
    UNION ALL
    SELECT 'lead without score', 'leads',
           COUNT(*) FILTER (WHERE score IS NULL), COUNT(*) FROM leads
    UNION ALL
    SELECT 'import without usable email', 'import_leads',
           COUNT(*) FILTER (WHERE NULLIF(TRIM(email), '') IS NULL),
           COUNT(*) FROM import_leads
    UNION ALL
    SELECT 'import already a lead', 'import_leads',
           COUNT(*) FILTER (WHERE EXISTS (SELECT 1 FROM leads AS l
                                          WHERE LOWER(l.email)
                                              = LOWER(TRIM(i.email)))),
           COUNT(*)
    FROM import_leads AS i
    UNION ALL
    SELECT 'attendance without check-out', 'attendance',
           COUNT(*) FILTER (WHERE check_out IS NULL), COUNT(*) FROM attendance
    UNION ALL
    SELECT 'salary differs from history', 'employees',
           COUNT(*) FILTER (WHERE e.salary IS DISTINCT FROM s.salary), COUNT(*)
    FROM employees AS e
    LEFT JOIN latest_salary AS s ON s.employee_id = e.employee_id
    WHERE e.terminated_on IS NULL
)
SELECT rule, table_name, failing, checked,
       ROUND(100.0 * failing / NULLIF(checked, 0), 1) AS pct
FROM rules
ORDER BY pct DESC, rule;
