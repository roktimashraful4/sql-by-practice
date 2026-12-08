-- SBP-B02-C10-E010-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E010 · Medium · The constraint that didn't catch it
-- additional step of the solution
-- This statement is expected to FAIL; the book prints the error it raises.

-- Setup: earlier steps this one depends on. Run in a scratch database,
-- or reload the data afterward with setup.sql.
-- from SBP-B02-C10-E010-S
CREATE UNIQUE INDEX leads_email_ci_key ON leads (LOWER(email));

-- This step
INSERT INTO leads (lead_id, full_name, email, source, status, created_at)
VALUES (2038, 'Ana Silva', 'Ana.Silva@AcmeRobotics.example', 'web', 'new',
        TIMESTAMPTZ '2026-01-20 09:00:00+00');
