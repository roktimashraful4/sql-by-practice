-- SBP-B02-C10-E017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E017 · Hard · A transfer with dates
-- solution

WITH closed AS (
    UPDATE department_history
    SET valid_to = DATE '2026-04-01'
    WHERE employee_id = 1011 AND valid_to IS NULL
    RETURNING employee_id
),
opened AS (
    INSERT INTO department_history (employee_id, department_id, valid_from,
                                    valid_to)
    SELECT employee_id, 3, DATE '2026-04-01', NULL FROM closed
),
moved AS (
    UPDATE employees SET department_id = 3
    WHERE employee_id IN (SELECT employee_id FROM closed)
)
SELECT COUNT(*) AS transfers FROM closed;

SELECT d.as_of, h.department_id
FROM (VALUES (DATE '2026-03-31'), (DATE '2026-04-01')) AS d(as_of)
JOIN department_history AS h
  ON h.employee_id = 1011
 AND h.valid_from <= d.as_of
 AND (h.valid_to IS NULL OR d.as_of < h.valid_to)
ORDER BY d.as_of;
