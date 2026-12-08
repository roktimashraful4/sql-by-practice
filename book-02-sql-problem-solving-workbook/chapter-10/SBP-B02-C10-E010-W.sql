-- SBP-B02-C10-E010-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E010 · Medium · The constraint that didn't catch it
-- the query as given in the problem

INSERT INTO leads (lead_id, full_name, email, source, status, created_at)
VALUES (2038, 'Ana Silva', 'Ana.Silva@AcmeRobotics.example', 'web', 'new',
        TIMESTAMPTZ '2026-01-20 09:00:00+00');

SELECT lead_id, email FROM leads
WHERE LOWER(email) = 'ana.silva@acmerobotics.example'
ORDER BY lead_id;
